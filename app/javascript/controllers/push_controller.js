// Pessoa 6 - pede permissão e inscreve o push (cenário 6.1)
// Targets (opcionais): button (botão "Ativar notificações"), status (texto de aviso).
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button", "status"]

  connect() {
    if ("serviceWorker" in navigator) {
      navigator.serviceWorker.register("/service-worker.js")
    }
    this.#showCurrentState()
  }

  async subscribe() {
    if (!("serviceWorker" in navigator) || !("PushManager" in window)) {
      this.#say("Este navegador não suporta notificações. A tela Início mostra o alerta mesmo assim.")
      return
    }

    try {
      const permission = await Notification.requestPermission()
      if (permission !== "granted") {
        this.#say("Notificações bloqueadas. Libere nas configurações do navegador para receber avisos.")
        return
      }

      const registration = await navigator.serviceWorker.ready
      const subscription =
        (await registration.pushManager.getSubscription()) ||
        (await registration.pushManager.subscribe({
          userVisibleOnly: true,
          applicationServerKey: this.#vapidPublicKey()
        }))

      const response = await fetch("/push_subscriptions", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content
        },
        body: JSON.stringify({
          endpoint: subscription.endpoint,
          p256dh: this.#bufferToBase64Url(subscription.getKey("p256dh")),
          auth: this.#bufferToBase64Url(subscription.getKey("auth"))
        })
      })

      if (!response.ok) throw new Error(`push_subscriptions ${response.status}`)
      this.#say("✅ Notificações ativadas neste aparelho.")
      if (this.hasButtonTarget) this.buttonTarget.disabled = true
    } catch (error) {
      console.error(error)
      this.#say("Não foi possível ativar as notificações agora. Tente de novo mais tarde.")
    }
  }

  async #showCurrentState() {
    if (!("serviceWorker" in navigator) || !("PushManager" in window) || !this.hasStatusTarget) return
    if (Notification.permission === "denied") {
      this.#say("Notificações bloqueadas. Libere nas configurações do navegador para receber avisos.")
      return
    }

    const registration = await navigator.serviceWorker.ready
    const existing = await registration.pushManager.getSubscription()
    if (existing && Notification.permission === "granted") {
      this.#say("✅ Notificações ativadas neste aparelho.")
    }
  }

  #say(text) {
    if (this.hasStatusTarget) this.statusTarget.textContent = text
  }

  #vapidPublicKey() {
    const base64 = document.querySelector('meta[name="vapid-public-key"]').content
    const padding = "=".repeat((4 - (base64.length % 4)) % 4)
    const normalized = (base64 + padding).replace(/-/g, "+").replace(/_/g, "/")
    const rawData = window.atob(normalized)
    return Uint8Array.from([...rawData].map((char) => char.charCodeAt(0)))
  }

  #bufferToBase64Url(buffer) {
    const bytes = new Uint8Array(buffer)
    let binary = ""
    bytes.forEach((byte) => (binary += String.fromCharCode(byte)))
    return window.btoa(binary).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "")
  }
}
