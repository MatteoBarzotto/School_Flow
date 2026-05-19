import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["query", "status", "category", "row"]

  apply() {
    const query = this.queryTarget.value.trim().toLowerCase()
    const status = this.statusTarget.value
    const category = this.categoryTarget.value

    this.rowTargets.forEach((row) => {
      const matchesQuery = row.dataset.query.includes(query)
      const matchesStatus = status === "" || row.dataset.status === status
      const matchesCategory = category === "" || row.dataset.category === category

      row.classList.toggle("hidden", !(matchesQuery && matchesStatus && matchesCategory))
    })
  }
}
