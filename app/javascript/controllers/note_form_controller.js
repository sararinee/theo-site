import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["content", "mood", "submit", "counter", "preview"]
  static values  = { max: { type: Number, default: 140 } }

  connect() {
    console.log("note-form connected")
    this.update()
  }

  update() {
    const content = this.hasContentTarget ? (this.contentTarget.value || "").trim() : ""
    const mood    = this.hasMoodTarget    ? (this.moodTarget.value || "").trim()    : ""

    if (this.hasCounterTarget && this.hasContentTarget) {
      const attrMax = parseInt(this.contentTarget.getAttribute("maxlength") || "", 10)
      const max     = Number.isFinite(attrMax) ? attrMax : this.maxValue
      const left    = max - content.length
      this.counterTarget.textContent = `${left} / ${max}`
      this.counterTarget.classList.toggle("is-low",      left <= 10 && left >= 0)
      this.counterTarget.classList.toggle("is-negative", left < 0)
    }

    if (this.hasSubmitTarget) {
      const canSubmit = (content.length > 0) || (mood.length > 0)
      this.submitTarget.disabled     = !canSubmit
      this.submitTarget.ariaDisabled = String(!canSubmit)
    }

    if (this.hasPreviewTarget && this.hasMoodTarget) {
      this.previewTarget.textContent = mood ? `mood: ${mood}` : ""
    }
  }
}