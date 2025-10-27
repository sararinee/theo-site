import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "output"]

  file() {
    const file = this.inputTarget.files[0]
    if (!file) {
      this.outputTarget.src = ""
      this.outputTarget.hidden = true
      return
    }
    const url = URL.createObjectURL(file)
    this.outputTarget.src = url
    this.outputTarget.hidden = false
    this.outputTarget.onload = () => URL.revokeObjectURL(url)
  }
}