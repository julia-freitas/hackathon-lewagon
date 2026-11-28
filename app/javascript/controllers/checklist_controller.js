import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "progress", "progressText", "count", "status" ]

  async toggle(event) {
    const form = event.currentTarget
    const checkbox = event.target
    if (!(checkbox instanceof HTMLInputElement) || checkbox.type !== "checkbox") return

    const previousValue = !checkbox.checked
    const formData = new FormData(form)
    checkbox.disabled = true
    this.setStatus("Salvando…")

    try {
      const response = await fetch(form.action, {
        method: "PATCH",
        headers: {
          Accept: "application/json",
          "X-CSRF-Token": document.querySelector("meta[name='csrf-token']")?.content || ""
        },
        credentials: "same-origin",
        body: formData
      })

      if (!response.ok) throw new Error("Não foi possível salvar o item.")

      const result = await response.json()
      checkbox.checked = result.checked
      this.progressTarget.value = result.percentage
      this.progressTarget.textContent = `${result.percentage}%`
      this.progressTextTarget.textContent = `${result.percentage}% preparada`
      this.countTarget.textContent = `${result.checked_count} de ${result.total} itens`
      this.setStatus("Alteração salva.")
    } catch (error) {
      checkbox.checked = previousValue
      this.setStatus("Não foi possível salvar. Tente novamente.")
    } finally {
      checkbox.disabled = false
    }
  }

  setStatus(message) {
    if (this.hasStatusTarget) this.statusTarget.textContent = message
  }
}
