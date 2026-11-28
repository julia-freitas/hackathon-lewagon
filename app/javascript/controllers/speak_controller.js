// Botão "Ouvir": lê em voz alta, em português, o texto do bloco marcado como "text".
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["text"]

  say() {
    if (!("speechSynthesis" in window)) return

    window.speechSynthesis.cancel()
    const fala = new SpeechSynthesisUtterance(this.textTarget.innerText)
    fala.lang = "pt-BR"
    fala.rate = 0.9
    window.speechSynthesis.speak(fala)
  }
}
