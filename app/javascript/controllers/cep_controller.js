// Pessoa 3 - busca o CEP na ViaCEP e escolhe o bairro (cenários 3.1 e 3.2).
// Se não achar, mostra a mensagem e deixa a pessoa escolher o bairro na lista.
import { Controller } from "@hotwired/stimulus"

const normalizar = (texto) => (texto || "").normalize("NFD").replace(/[̀-ͯ]/g, "").toLowerCase().trim()

export default class extends Controller {
  static targets = ["cep", "bairro", "rua", "mensagem"]

  async buscar() {
    const cep = this.cepTarget.value.replace(/\D/g, "")
    if (cep.length === 0) return
    if (cep.length !== 8) return this.avisar("CEP precisa ter 8 números. Se preferir, escolha o bairro na lista.")

    try {
      const resposta = await fetch(`https://viacep.com.br/ws/${cep}/json/`)
      const dados = await resposta.json()
      if (dados.erro) return this.avisar("Não encontramos esse CEP. Escolha o seu bairro na lista.")

      if (dados.logradouro && !this.ruaTarget.value) this.ruaTarget.value = dados.logradouro
      const opcao = Array.from(this.bairroTarget.options).find((o) => normalizar(o.text) === normalizar(dados.bairro))
      if (opcao) {
        this.bairroTarget.value = opcao.value
        this.avisar(`Bairro encontrado: ${opcao.text}.`, true)
      } else {
        this.avisar(`O bairro ${dados.bairro || ""} ainda não está no app. Escolha o mais perto na lista.`)
      }
    } catch (erro) {
      this.avisar("Não conseguimos buscar o CEP agora. Escolha o seu bairro na lista.")
    }
  }

  localizar() {
    if (!navigator.geolocation) return this.avisar("Este celular não deixa usar a localização. Escolha o bairro na lista.")

    navigator.geolocation.getCurrentPosition((pos) => {
      const { latitude, longitude } = pos.coords
      let melhor = null
      let menor = Infinity
      Array.from(this.bairroTarget.options).forEach((o) => {
        if (!o.dataset.lat) return
        const d = (o.dataset.lat - latitude) ** 2 + (o.dataset.lng - longitude) ** 2
        if (d < menor) { menor = d; melhor = o }
      })
      if (melhor) {
        this.bairroTarget.value = melhor.value
        this.avisar(`Bairro mais perto de você: ${melhor.text}.`, true)
      }
    }, () => this.avisar("Você não liberou a localização. Use o CEP ou escolha o bairro na lista."))
  }

  avisar(texto, ok = false) {
    this.mensagemTarget.textContent = texto
    this.mensagemTarget.classList.toggle("ok", ok)
  }
}
