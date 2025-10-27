import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  onLoad(event) {
    const href = event?.detail?.fetchResponse?.response?.url || window.location.href

    try {
      const url = new URL(href)
      const sp = url.searchParams
      const touched = ["page", "q", "mood", "sort", "per_page"].some(k => sp.has(k))
      if (touched) this.element.scrollIntoView({ behavior: "smooth", block: "start" })
    } catch {
      this.element.scrollIntoView({ behavior: "smooth", block: "start" })
    }
  }
}