import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "button", "status", "neighborhood"]

  connect() {
    this.buttonTarget.disabled = false
  }

  disconnect() {
    this.request?.abort()
    this.request = null
  }

  changeCep() {
    this.editNeighborhood()
    this.inputTarget.setCustomValidity("")
    if (this.filledNeighborhood === this.neighborhoodTarget.value) this.neighborhoodTarget.value = ""
    this.filledNeighborhood = null
    if (this.validCep(this.inputTarget.value.trim())) this.lookup()
  }

  editNeighborhood() {
    this.request?.abort()
    this.request = null
    this.buttonTarget.disabled = false
    this.statusTarget.textContent = ""
  }

  async beforeSubmit(event) {
    const form = this.inputTarget.form
    if (event.target !== form) return
    if (this.inputTarget.validity.customError) {
      event.preventDefault()
      this.inputTarget.reportValidity()
      return
    }
    if (!this.request) return

    event.preventDefault()
    if (this.waitingToSubmit) return

    this.waitingToSubmit = true
    await this.pendingLookup
    this.waitingToSubmit = false
    if (form.isConnected) form.requestSubmit(event.submitter || undefined)
  }

  validCep(value) {
    return /^[0-9]{5}-?[0-9]{3}$/.test(value)
  }

  lookup() {
    if (this.request) return
    const value = this.inputTarget.value.trim()
    if (!this.validCep(value)) {
      this.statusTarget.textContent = "Informe um CEP de 8 dígitos."
      return
    }

    this.pendingLookup = this.fetchAddress(value)
    return this.pendingLookup
  }

  async fetchAddress(value) {
    const request = new AbortController()
    this.request = request
    this.buttonTarget.disabled = true
    this.statusTarget.textContent = "Consultando CEP…"
    const timeout = setTimeout(() => request.abort(), 5000)

    try {
      const response = await fetch(`https://viacep.com.br/ws/${value.replace("-", "")}/json/`, {
        signal: request.signal,
        credentials: "omit",
        referrerPolicy: "no-referrer"
      })
      if (!response.ok) throw new Error("Falha na consulta do CEP")

      const address = await response.json()
      if (this.request !== request) return

      if (address.erro) {
        this.statusTarget.textContent = "CEP não encontrado. Confira os dígitos e tente novamente."
        return
      }

      if (address.ibge !== "3304557") {
        const message = "Informe um CEP da cidade do Rio de Janeiro ou deixe o CEP em branco."
        this.inputTarget.setCustomValidity(message)
        this.statusTarget.textContent = message
        return
      }

      const neighborhood = address.bairro?.trim()
      if (!neighborhood) {
        this.statusTarget.textContent = "Este CEP não informa o bairro. Digite o bairro manualmente."
        return
      }

      this.neighborhoodTarget.value = neighborhood
      this.filledNeighborhood = neighborhood
      this.statusTarget.textContent = [address.logradouro, neighborhood, "Rio de Janeiro / RJ"].filter(Boolean).join(" · ")
    } catch {
      if (this.request === request) {
        this.statusTarget.textContent = "Não foi possível consultar o CEP agora. Você ainda pode salvar o formulário."
      }
    } finally {
      clearTimeout(timeout)
      if (this.request === request) {
        this.request = null
        this.buttonTarget.disabled = false
      }
    }
  }
}
