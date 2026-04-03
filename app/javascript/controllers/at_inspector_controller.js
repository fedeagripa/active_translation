import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  toggle() {
    document.body.classList.toggle("at-heatmap-active")
    const isActive = document.body.classList.contains("at-heatmap-active")
    
    // Save state so it persists across navigations
    localStorage.setItem("at-heatmap-enabled", isActive)
  }

  connect() {
    if (localStorage.getItem("at-heatmap-enabled") === "true") {
      document.body.classList.add("at-heatmap-active")
    }
  }
}
