module IconHelper
  ICON_PATHS = {
    sun: '<circle cx="12" cy="12" r="4"/><path d="M12 2v2m0 16v2M2 12h2m16 0h2M5 5l1.5 1.5m11 11L19 19M5 19l1.5-1.5m11-11L19 5"/>',
    cloud: '<path d="M6 18a4 4 0 0 1-1-7.9A7 7 0 0 1 18.7 9 4.5 4.5 0 0 1 19 18Z"/>',
    rain: '<path d="M6 14a4 4 0 0 1-1-7 6 6 0 0 1 12 0 4 4 0 0 1 1 7M8 17l-1 3m6-3-1 3m6-3-1 3"/>',
    storm: '<path d="M5 14a4 4 0 0 1 0-7 6 6 0 0 1 12 0 4 4 0 0 1 2 7M13 12l-4 6h5l-3 5"/>',
    wind: '<path d="M3 8h12a3 3 0 1 0-3-3M2 12h17a3 3 0 1 1-3 3M4 16h5a3 3 0 1 1-3 3"/>',
    heat: '<path d="M10 14V5a3 3 0 0 1 6 0v9a5 5 0 1 1-6 0M13 8v10"/><circle cx="13" cy="18" r="1"/>',
    warning: '<path d="m12 3 10 18H2Z"/><path d="M12 9v5m0 3v.1"/>',
    check: '<circle cx="12" cy="12" r="9"/><path d="m7 12 3 3 7-7"/>',
    question: '<circle cx="12" cy="12" r="9"/><path d="M9 9a3 3 0 0 1 6 0c0 2-3 2-3 4m0 4v.1"/>',
    pin: '<path d="M20 10c0 6-8 12-8 12S4 16 4 10a8 8 0 1 1 16 0Z"/><circle cx="12" cy="10" r="3"/>',
    phone: '<path d="m7 3 3 5-3 3a16 16 0 0 0 6 6l3-3 5 3-1 4C10 22 2 14 3 4Z"/>',
    shelter: '<path d="m3 10 9-7 9 7M5 9v12h14V9M10 21v-7h4v7"/>',
    health: '<path d="M9 3h6v6h6v6h-6v6H9v-6H3V9h6Z"/>',
    car: '<path d="m5 5-3 7v6h20v-6l-3-7ZM2 12h20M5 18v3m14-3v3M6 15h1m10 0h1"/>',
    sos: '<circle cx="12" cy="12" r="9"/><circle cx="12" cy="12" r="4"/><path d="m5.6 5.6 3.6 3.6m5.6 5.6 3.6 3.6m0-12.8-3.6 3.6m-5.6 5.6-3.6 3.6"/>',
    people: '<circle cx="9" cy="7" r="3"/><path d="M3 21v-3a6 6 0 0 1 12 0v3M16 4a3 3 0 0 1 0 6m2 4a5 5 0 0 1 3 5v2"/>',
    water: '<path d="M12 2S5 10 5 15a7 7 0 0 0 14 0c0-5-7-13-7-13ZM9 15a3 3 0 0 0 3 3"/>',
    calendar: '<rect x="3" y="5" width="18" height="16" rx="2"/><path d="M7 2v6m10-6v6M3 11h18M7 15h2m4 0h2m-8 3h2"/>',
    volume: '<path d="M3 9h4l5-5v16l-5-5H3ZM16 8a6 6 0 0 1 0 8m3-11a10 10 0 0 1 0 14"/>',
    bag: '<rect x="5" y="6" width="14" height="16" rx="3"/><path d="M9 6V4a3 3 0 0 1 6 0v2M8 13h8v6H8Z"/>',
    flashlight: '<path d="M8 2h8v5l-2 4v11h-4V11L8 7ZM8 7h8m-6 8h4"/>',
    document: '<path d="M14 2H5v20h14V7ZM14 2v5h5M8 12h8m-8 4h8"/>',
    exit: '<path d="M10 3H3v18h7m-2-9h13m-5-5 5 5-5 5"/>',
    window: '<rect x="3" y="3" width="18" height="18" rx="1"/><path d="M12 3v18M3 12h18"/>',
    tree: '<path d="m12 2-7 9h4l-6 7h18l-6-7h4ZM12 18v4"/>',
    box: '<path d="m3 7 9-5 9 5v11l-9 4-9-4ZM3 7l9 5 9-5m-9 5v10M7 4l10 5"/>',
    battery: '<rect x="2" y="6" width="18" height="12" rx="2"/><path d="M22 10v4M6 9v6m4-6v6m4-6v6"/>',
    camera: '<path d="m8 3-2 4H2v14h20V7h-4l-2-4Z"/><circle cx="12" cy="13" r="4"/>',
    message: '<path d="M21 3H3v14h5l4 4 4-4h5ZM7 8h10M7 12h7"/>',
    megaphone: '<path d="m3 9 18-6v18L3 15ZM3 9v6m4 1 2 6h4l-2-5M17 5v14"/>',
    map: '<path d="m2 5 7-3 6 3 7-3v17l-7 3-6-3-7 3ZM9 2v17m6-14v17"/>',
    heart: '<path d="M20 4a5 5 0 0 0-8 2 5 5 0 0 0-8-2c-6 6 8 17 8 17S26 10 20 4Z"/>',
    circle: '<circle cx="12" cy="12" r="9"/>'
  }.freeze

  def icon(name, size: nil)
    tag.svg(
      ICON_PATHS.fetch(name.to_s.to_sym, ICON_PATHS[:question]).html_safe,
      xmlns: "http://www.w3.org/2000/svg", viewBox: "0 0 24 24",
      width: size || "1em", height: size || "1em", fill: "none", stroke: "currentColor",
      "stroke-width": 1.75, "stroke-linecap": "round", "stroke-linejoin": "round",
      class: "app-icon", "aria-hidden": true, focusable: false
    )
  end

  def map_icons
    HelpRequest::KINDS.values.to_h { |info| [ info[:icon], icon(info[:icon], size: 22) ] }
  end
end
