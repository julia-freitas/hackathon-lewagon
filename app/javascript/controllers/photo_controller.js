// Pessoa 4 - antes de enviar, redesenha a foto num canvas.
// Isso remove os metadados (incluindo a localização GPS) e diminui o tamanho do arquivo.
import { Controller } from "@hotwired/stimulus"

const MAX_SIDE = 1600

export default class extends Controller {
  static targets = ["input"]

  async strip() {
    const input = this.inputTarget
    const file = input.files[0]
    if (!file || !file.type.startsWith("image/")) return

    try {
      const bitmap = await createImageBitmap(file)
      const scale = Math.min(1, MAX_SIDE / Math.max(bitmap.width, bitmap.height))
      const canvas = document.createElement("canvas")
      canvas.width = Math.round(bitmap.width * scale)
      canvas.height = Math.round(bitmap.height * scale)
      canvas.getContext("2d").drawImage(bitmap, 0, 0, canvas.width, canvas.height)

      const blob = await new Promise((resolve) => canvas.toBlob(resolve, "image/jpeg", 0.85))
      if (!blob) return

      const name = file.name.replace(/\.[^.]+$/, "") + ".jpg"
      const cleanFile = new File([blob], name, { type: "image/jpeg" })
      const transfer = new DataTransfer()
      transfer.items.add(cleanFile)
      input.files = transfer.files
    } catch (error) {
      // Navegador não conseguiu ler a imagem (ex.: HEIC fora do Safari): envia o arquivo original.
      console.warn("Não foi possível limpar a foto:", error)
    }
  }
}
