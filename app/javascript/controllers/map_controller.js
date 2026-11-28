// Pessoa 5 e 6 - mapa Leaflet (cenários 5.1, 6.3)
//
// Uso:
//   <div data-controller="map"
//        data-map-points-value='[{"lat":..,"lng":..,"radius":300,"color":"#d7263d","icon":"sos","kind":"Resgate","url":"/help_requests/1"}]'
//        data-map-center-value='{"latitude":-22.9,"longitude":-43.17}'
//        data-map-bounds-value='{"south":..,"west":..,"north":..,"east":..}'
//        data-map-focus-value="1" data-map-locate-value="true"></div>
//
// Cada ponto com "radius" vira um círculo; sem "radius" vira só um marcador (útil para abrigos, Pessoa 6).
import { Controller } from "@hotwired/stimulus"

const LEAFLET_VERSION = "1.9.4"
let leafletLoading

// Carrega o Leaflet do CDN só nas páginas que têm mapa
function loadLeaflet() {
  if (window.L) return Promise.resolve(window.L)
  if (leafletLoading) return leafletLoading

  leafletLoading = new Promise((resolve, reject) => {
    const css = document.createElement("link")
    css.rel = "stylesheet"
    css.href = `https://unpkg.com/leaflet@${LEAFLET_VERSION}/dist/leaflet.css`
    document.head.appendChild(css)

    const script = document.createElement("script")
    script.src = `https://unpkg.com/leaflet@${LEAFLET_VERSION}/dist/leaflet.js`
    script.onload = () => resolve(window.L)
    script.onerror = reject
    document.head.appendChild(script)
  })
  return leafletLoading
}

export default class extends Controller {
  static values = {
    points: Array,
    icons: Object,
    center: Object,
    bounds: Object,
    focus: String,
    locate: Boolean,
    zoom: { type: Number, default: 13 }
  }

  async connect() {
    const L = await loadLeaflet()
    if (!this.element.isConnected) return

    const center = this.hasCenterValue ? [this.centerValue.latitude, this.centerValue.longitude] : [-22.9068, -43.1729]
    const options = { scrollWheelZoom: false }

    // Mantém o mapa dentro do Estado do RJ
    if (this.hasBoundsValue && this.boundsValue.south) {
      const b = this.boundsValue
      options.maxBounds = L.latLngBounds([b.south, b.west], [b.north, b.east]).pad(0.15)
      options.maxBoundsViscosity = 1
      options.minZoom = 8
    }

    this.map = L.map(this.element, options).setView(center, this.zoomValue)
    L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png", {
      maxZoom: 19,
      attribution: "© OpenStreetMap"
    }).addTo(this.map)

    this.drawPoints(L)
    this.fitView(L)
    if (this.locateValue) this.showMyLocation(L)
  }

  disconnect() {
    if (this.map) this.map.remove()
    this.map = null
  }

  drawPoints(L) {
    this.layers = []
    this.pointsValue.forEach(point => {
      const markerIcon = Object.hasOwn(this.iconsValue, point.icon) ? this.iconsValue[point.icon] : null
      const go = () => { if (!point.url) return; if (window.Turbo) window.Turbo.visit(point.url); else window.location = point.url }
      if (point.radius) {
        const circle = L.circle([point.lat, point.lng], {
          radius: point.radius,
          color: point.color || "#0d6efd",
          fillColor: point.color || "#0d6efd",
          fillOpacity: point.mine ? 0.3 : 0.18,
          weight: 2,
          dashArray: point.mine ? "6 4" : null
        }).addTo(this.map).on("click", go)
        if (point.kind) circle.bindTooltip(point.kind)
        this.layers.push({ point, layer: circle })
      }
      if (markerIcon || !point.radius) {
        const marker = L.marker([point.lat, point.lng], {
          icon: markerIcon
            ? L.divIcon({ className: "", html: `<div class="map-pin">${markerIcon}</div>`, iconSize: [32, 32], iconAnchor: [16, 16] })
            : new L.Icon.Default(),
          title: point.kind || ""
        }).addTo(this.map).on("click", go)
        if (!point.radius) this.layers.push({ point, layer: marker })
      }
    })
  }

  fitView(L) {
    const focused = this.layers.find(({ point }) => String(point.id) === this.focusValue)
    if (focused) {
      this.map.setView(focused.layer.getLatLng(), 15)
    } else if (this.layers.length) {
      const group = L.featureGroup(this.layers.map(({ layer }) => layer))
      this.map.fitBounds(group.getBounds(), { padding: [30, 30], maxZoom: 15 })
    }
  }

  showMyLocation(L) {
    if (!navigator.geolocation) return
    navigator.geolocation.getCurrentPosition(pos => {
      if (!this.map) return
      const here = [pos.coords.latitude, pos.coords.longitude]
      L.marker(here, {
        icon: L.divIcon({ className: "", html: '<div class="map-me"></div>', iconSize: [18, 18] }),
        zIndexOffset: 1000
      }).addTo(this.map).bindTooltip("Você")
    }, () => {}, { timeout: 8000, maximumAge: 60000 })
  }
}
