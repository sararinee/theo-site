import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["btn", "msg"]

  async copy() {
    const url = window.location.href
    try {
      await navigator.clipboard.writeText(url)
      if (this.hasMsgTarget) this.hasMsgTarget.textContent = "Copied!"
      if (this.hasBtnTarget) { const t = this.hasBtnTarget
        const orif = t.textContent; t.textContent = "Copied!"; t.disabled = true
        setTimeout(() => { t.textContent = orig; t.disabled = false; if (this.hasMsgTarget) this.hasMsgTarget.textContent = "" }, 1200)
      }
    } catch (e) {
      if (this.hasMsgTarget) this.msgTarget.textContent = "failed to copy"
    }
  }  
}

