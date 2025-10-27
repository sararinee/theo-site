import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { delay: { type: Number, default: 400 } }

  Input() {
    this._debounce(() => this.element.requestSubmit())
  }

  change() {
    this.element.requestSubmit()
  }

  _debounce(fn) {
    clearTimeout(this._t)
    this._t = setTimeout(fn, this.delayValue)
  }
}