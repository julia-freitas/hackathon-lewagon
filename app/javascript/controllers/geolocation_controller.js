// Pessoa 3 e 5 - pega a localização do GPS (cenários 3.1, 5.1)
//
// Preenche os campos escondidos de latitude/longitude com a posição atual.
// Targets (todos opcionais): latitude, longitude, status (texto de aviso), submit (botão travado até ter posição).
// Values: bounds = {south, west, north, east} para recusar posições fora da área atendida.
import { Controller } from "@hotwired/stimulus"

const RJ_BOUNDS = { south: -23.37, west: -44.89, north: -20.76, east: -40.96 }

export default class extends Controller {
  static targets = ["latitude", "longitude", "status", "submit"]
  static values = { bounds: { type: Object, default: RJ_BOUNDS } }

  connect() {
    this.lock(true)
    if (!navigator.geolocation) {
      return this.say("Seu navegador não informa a localização. Não é possível enviar o pedido.")
    }
    navigator.geolocation.getCurrentPosition(
      pos => this.found(pos.coords),
      () => this.say("Não conseguimos sua localização. Permita o acesso à localização no navegador e recarregue a página."),
      { enableHighAccuracy: true, timeout: 10000, maximumAge: 60000 }
    )
  }

  found({ latitude, longitude }) {
    const b = this.boundsValue
    const inside = latitude >= b.south && latitude <= b.north && longitude >= b.west && longitude <= b.east
    if (!inside) {
      return this.say("Você está fora do Estado do Rio de Janeiro. A Rede de Ajuda atende apenas o RJ.")
    }
    if (this.hasLatitudeTarget) this.latitudeTarget.value = latitude
    if (this.hasLongitudeTarget) this.longitudeTarget.value = longitude
    this.say("Será usada sua localização atual (área de ~300 m, sem endereço exato).")
    this.lock(false)
  }

  say(text) {
    if (this.hasStatusTarget) this.statusTarget.textContent = text
  }

  lock(locked) {
    if (this.hasSubmitTarget) this.submitTarget.disabled = locked
  }
}
