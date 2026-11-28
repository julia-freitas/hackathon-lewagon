// Pessoa 3 - busca do CEP na ViaCEP e escolha do bairro (cenários 3.1, 3.2)
//
// Ao sair do campo CEP, consulta a ViaCEP, preenche a rua e escolhe o bairro na lista
// quando o nome bate. Se a consulta falhar, a pessoa continua preenchendo na mão.
// Targets: cep, street, neighborhood (select), status (texto de aviso).
import { Controller } from "@hotwired/stimulus"

const normalize = (text) =>
  (text || "").normalize("NFD").replace(/[̀-ͯ]/g, "").trim().toLowerCase()

export default class extends Controller {
  static targets = ["cep", "street", "neighborhood", "status"]

  async lookup() {
    const digits = this.cepTarget.value.replace(/\D/g, "")
    if (digits.length === 0) return this.say("")
    if (digits.length !== 8) return this.say("⚠️ O CEP tem 8 números. Confira ou escolha o bairro na lista.")

    this.say("Buscando o CEP...")
    try {
      const response = await fetch(`https://viacep.com.br/ws/${digits}/json/`)
      if (!response.ok) throw new Error(`ViaCEP ${response.status}`)
      const data = await response.json()
      if (data.erro) return this.say("⚠️ CEP não encontrado. Escolha seu bairro na lista.")

      if (this.hasStreetTarget && data.logradouro && !this.streetTarget.value) {
        this.streetTarget.value = data.logradouro
      }
      this.pickNeighborhood(data.bairro)
    } catch (error) {
      this.say("⚠️ Não deu para buscar o CEP agora. Preencha a rua e escolha seu bairro na lista.")
    }
  }

  pickNeighborhood(name) {
    if (!this.hasNeighborhoodTarget) return this.say("")

    const wanted = normalize(name)
    const option = Array.from(this.neighborhoodTarget.options).find(
      (opt) => opt.value && normalize(opt.text) === wanted
    )

    if (option) {
      this.neighborhoodTarget.value = option.value
      this.say(`✅ Bairro: ${option.text}`)
    } else {
      this.say(`⚠️ Ainda não temos alertas para ${name || "este bairro"}. Escolha o bairro mais próximo na lista.`)
    }
  }

  say(text) {
    if (this.hasStatusTarget) this.statusTarget.textContent = text
  }
}
