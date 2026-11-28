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

  clear() {
    this.request?.abort()
    this.request = null
    this.buttonTarget.disabled = false
    this.statusTarget.textContent = ""
    this.neighborhoodTarget.value = ""
  }

  async lookup() {
    const value = this.inputTarget.value.trim()
    if (!/^[0-9]{5}-?[0-9]{3}$/.test(value)) {
      this.statusTarget.textContent = "Informe um CEP de 8 dígitos."
      return
    }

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

      const city = [address.localidade, address.uf].filter(Boolean).join(" / ")
      const description = [address.logradouro, address.bairro, city].filter(Boolean).join(" · ")
      const option = this.findNeighborhood(address)
      if (option) this.neighborhoodTarget.value = option.value
      const message = option ? "Bairro selecionado. Salve para usar a previsão desse local." : "Bairro indisponível para previsão. Confira a lista de bairros disponíveis."
      this.statusTarget.textContent = [description, message].filter(Boolean).join(". ")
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

  findNeighborhood(address) {
    if (address.ibge !== "3304557" || !address.bairro) return

    const neighborhood = address.bairro.trim().toLocaleLowerCase("pt-BR")
    return Array.from(this.neighborhoodTarget.options).find(option =>
      option.value && option.text.trim().toLocaleLowerCase("pt-BR") === neighborhood
    )
  }
}
