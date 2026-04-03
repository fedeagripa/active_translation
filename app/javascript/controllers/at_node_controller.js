import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { 
    key: String, 
    original: String,
    path: String // Added to send context to the AI
  }

  connect() {
    this.registerMissing()
  }

  click(event) {
    if (!document.body.classList.contains("at-heatmap-active")) return

    event.preventDefault()
    
    // Trigger a Turbo visit to the edit path, targeting the local frame
    const editUrl = `/active_translate/entries/${this.keyValue}/edit`
    this.element.src = editUrl // If using turbo-frame auto-loading
  }

  async registerMissing() {
    // Only register if it hasn't been translated/verified yet
    // You can add logic here to check if it's already "verified" via a class
    await this.apiFetch("/active_translate/entries", {
      method: 'POST',
      body: JSON.stringify({ 
        key: this.keyValue, 
        text: this.originalValue,
        path: this.pathValue,
        locale: document.documentElement.lang || 'en'
      })
    })
  }

  async ignore(event) {
    event.preventDefault()
    if (await this.apiFetch(`/active_translate/entries/${this.keyValue}/ignore`, { method: 'PATCH' })) {
      this.element.innerHTML = this.originalValue
      this.element.classList.remove('at-unverified')
      this.element.querySelector('.at-controls')?.remove()
    }
  }

  async verify(event) {
    event.preventDefault()
    if (await this.apiFetch(`/active_translate/entries/${this.keyValue}/verify`, { method: 'PATCH' })) {
      this.element.classList.remove('at-unverified')
      this.element.querySelector('.at-controls')?.remove()
    }
  }

  // Private helper to handle headers and CSRF
  async apiFetch(url, options = {}) {
    const response = await fetch(url, {
      ...options,
      headers: {
        'Content-Type': 'application/json',
        'X-CSRF-Token': document.querySelector('meta[name="csrf-token"]')?.content,
        ...options.headers
      }
    })
    return response.ok
  }
}
