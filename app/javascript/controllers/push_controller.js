// Pessoa 6 - pede permissão e inscreve o push (cenário 6.1)
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    if ("serviceWorker" in navigator) {
      navigator.serviceWorker.register("/service-worker.js")
    }
  }

  async subscribe() {
    if (!("serviceWorker" in navigator) || !("PushManager" in window)) {
      alert("Este navegador não suporta notificações push. A tela Início vai mostrar o alerta mesmo assim.")
      return
    }

    const permission = await Notification.requestPermission()
    if (permission !== "granted") return

    const registration = await navigator.serviceWorker.ready
    const subscription =
      (await registration.pushManager.getSubscription()) ||
      (await registration.pushManager.subscribe({
        userVisibleOnly: true,
        applicationServerKey: this.#vapidPublicKey()
      }))

    await fetch("/push_subscriptions", {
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
