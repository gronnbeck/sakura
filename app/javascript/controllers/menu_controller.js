import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  toggle() {
    this.element.classList.toggle("open")
  }

  close() {
    this.element.classList.remove("open")
  }

  connect() {
    this._close = this.close.bind(this)
    document.addEventListener("turbo:before-visit", this._close)
  }

  disconnect() {
    document.removeEventListener("turbo:before-visit", this._close)
  }
}
