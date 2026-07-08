import { Controller } from "@hotwired/stimulus"
import { Turbo } from "@hotwired/turbo-rails"

export default class extends Controller {
  static values = { key: String, original: String, path: String }

  connect() {
    this.registerMissing()
  }

  click(event) {
    if (!document.body.classList.contains("at-heatmap-active")) return
    event.preventDefault()
    Turbo.visit(`/active_translate/entries/${this.keyValue}/edit`)
  }

  async registerMissing() {
    await this.apiFetch("/active_translate/entries", {
      method: "POST",
      body: JSON.stringify({
        key: this.keyValue,
        text: this.originalValue,
        path: this.pathValue,
        locale: document.documentElement.lang || "en"
      })
    })
  }

  async ignore(event) {
    event.preventDefault()
    if (await this.apiFetch(`/active_translate/entries/${this.keyValue}/ignore`, { method: "PATCH" })) {
      this.element.innerHTML = this.originalValue
      this.element.classList.remove("at-unverified")
      this.element.querySelector(".at-controls")?.remove()
    }
  }

  async verify(event) {
    event.preventDefault()
    if (await this.apiFetch(`/active_translate/entries/${this.keyValue}/verify`, { method: "PATCH" })) {
      this.element.classList.remove("at-unverified")
      this.element.querySelector(".at-controls")?.remove()
    }
  }

  async apiFetch(url, options = {}) {
    const response = await fetch(url, {
      ...options,
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]')?.content,
        ...options.headers
      }
    })
    return response.ok
  }
}
