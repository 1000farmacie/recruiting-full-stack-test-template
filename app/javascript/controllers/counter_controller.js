import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input"]

  connect() {
    this.value = parseInt(this.inputTarget.value) || 0
  }

  increment() {
    this.value++
    this.update()
  }

  decrement() {
    if (this.value > 0) {
      this.value--
      this.update()
    }
  }

  update() {
    this.inputTarget.value = this.value
  }
}