import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["icon", "nameField", "active"]

  toggle() {
    const isActive = this.activeTarget.value === "1"
    this.activeTarget.value = isActive ? "0" : "1"
    this.iconTarget.classList.toggle("bi-bookmark-fill", !isActive)
    this.iconTarget.classList.toggle("text-warning", !isActive)
    this.iconTarget.classList.toggle("bi-bookmark", isActive)
    this.iconTarget.classList.toggle("text-muted", isActive)
    this.nameFieldTarget.classList.toggle("d-none", isActive)
  }
}
