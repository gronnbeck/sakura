import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.close = this.close.bind(this)
    document.addEventListener("turbo:before-visit", this.close)
  }

  disconnect() {
    document.removeEventListener("turbo:before-visit", this.close)
  }

  close() {
    this.element.removeAttribute("open")
  }
}
