# Pessoa 2: textos simples de nível, ícone e "o que fazer" (cenários 2.2, 2.3)
module GuidanceHelper
  LEVEL_WORDS = {
    "verde" => "Tranquilo",
    "amarelo" => "Atenção",
    "laranja" => "Cuidado",
    "vermelho" => "Perigo"
  }.freeze

  STEPS = {
    "chuva" => [
      [ "🔦", "Separe lanterna, pilhas e vela." ],
      [ "📄", "Guarde documentos e remédios em saco plástico, em lugar alto." ],
      [ "🏃", "Se a parede rachar ou a água subir, saia de casa." ]
    ],
    "vento" => [
      [ "🪟", "Feche portas e janelas." ],
      [ "🌳", "Fique longe de árvores, postes e fios." ],
      [ "🏠", "Recolha objetos soltos do quintal e da laje." ]
    ],
    "calor" => [
      [ "💧", "Beba água muitas vezes, mesmo sem sede." ],
      [ "☀️", "Evite o sol das 10h às 16h e ventile a casa." ],
      [ "👵", "Cuide de idosos, bebês e animais. Tontura ou pele quente e seca: ligue 192." ]
    ],
    "normal" => [
      [ "🎒", "Deixe pronta uma mochila com água, lanterna e documentos." ],
      [ "📱", "Mantenha o celular carregado." ],
      [ "🗺️", "Saiba onde fica o abrigo mais perto de casa." ]
    ]
  }.freeze

  def level_word(level)
    LEVEL_WORDS.fetch(level.to_s, "Tranquilo")
  end

  def forecast_kind(forecast)
    return "normal" if forecast.nil?
    return "calor" if forecast.temp_max.to_f >= 35
    return "vento" if forecast.wind_kmh.to_f >= 60 && forecast.rain_mm.to_f < 10
    return "chuva" if forecast.rain_mm.to_f >= 10

    "normal"
  end

  def forecast_icon(forecast)
    return "⛅" if forecast.nil?
    return "⛈️" if forecast.rain_mm.to_f >= 30
    return "🌧️" if forecast.rain_mm.to_f >= 10
    return "🌦️" if forecast.rain_mm.to_f >= 1
    return "🥵" if forecast.temp_max.to_f >= 35
    return "💨" if forecast.wind_kmh.to_f >= 60

    forecast.rain_probability.to_i >= 40 ? "⛅" : "☀️"
  end

  def forecast_phrase(forecast)
    return "Sem previsão" if forecast.nil?
    return "Temporal" if forecast.rain_mm.to_f >= 50
    return "Chuva forte" if forecast.rain_mm.to_f >= 30
    return "Chuva" if forecast.rain_mm.to_f >= 10
    return "Chuva fraca" if forecast.rain_mm.to_f >= 1
    return "Calor forte" if forecast.temp_max.to_f >= 38
    return "Muito quente" if forecast.temp_max.to_f >= 35
    return "Vento forte" if forecast.wind_kmh.to_f >= 60

    forecast.rain_probability.to_i >= 40 ? "Nublado" : "Sol"
  end

  def what_to_do(forecast)
    STEPS.fetch(forecast_kind(forecast))
  end

  def day_label(date)
    return "Hoje" if date == Date.current
    return "Amanhã" if date == Date.current + 1

    %w[Dom Seg Ter Qua Qui Sex Sáb].fetch(date.wday)
  end

  def distance_label(km)
    return "" if km.nil?
    return "menos de 100 m" if km < 0.1
    return "#{(km * 1000 / 50).round * 50} m" if km < 1

    "#{number_with_precision(km, precision: 1, separator: ',')} km"
  end

  def alert_title(alert)
    { "chuva" => "Alerta de chuva forte", "vento" => "Alerta de vento forte", "calor" => "Alerta de calor" }
      .fetch(alert.kind, "Alerta")
  end
end
