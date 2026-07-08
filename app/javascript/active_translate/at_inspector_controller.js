import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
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
