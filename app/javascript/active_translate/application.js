import { Application, Controller } from "@hotwired/stimulus"

class AtNodeController extends Controller {
  static values = { key: String, original: String, path: String }

  connect() {
    this.registerMissing()
  }

  click(event) {
    if (!document.body.classList.contains("at-heatmap-active")) return
    event.preventDefault()
    const editUrl = `/active_translate/entries/${this.keyValue}/edit`
    Turbo.visit(editUrl)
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

class AtInspectorController extends Controller {
  connect() {
    if (localStorage.getItem("at-heatmap-enabled") === "true") {
      document.body.classList.add("at-heatmap-active")
    }
  }

  toggle() {
    document.body.classList.toggle("at-heatmap-active")
    const isActive = document.body.classList.contains("at-heatmap-active")
    localStorage.setItem("at-heatmap-enabled", isActive)
  }
}

const application = Application.start()
application.register("at-node", AtNodeController)
application.register("at-inspector", AtInspectorController)
