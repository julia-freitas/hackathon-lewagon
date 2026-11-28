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
      [ :flashlight, "Separe lanterna, pilhas e vela." ],
      [ :document, "Guarde documentos e remédios em saco plástico, em lugar alto." ],
      [ :exit, "Se a parede rachar ou a água subir, saia de casa." ]
    ],
    "vento" => [
      [ :window, "Feche portas e janelas." ],
      [ :tree, "Fique longe de árvores, postes e fios." ],
      [ :shelter, "Recolha objetos soltos do quintal e da laje." ]
    ],
    "calor" => [
      [ :water, "Beba água muitas vezes, mesmo sem sede." ],
      [ :sun, "Evite o sol das 10h às 16h e ventile a casa." ],
      [ :people, "Cuide de idosos, bebês e animais. Tontura ou pele quente e seca: ligue 192." ]
    ],
    "normal" => [
      [ :bag, "Deixe pronta uma mochila com água, lanterna e documentos." ],
      [ :battery, "Mantenha o celular carregado." ],
      [ :map, "Saiba onde fica o abrigo mais perto de casa." ]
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
    return :cloud if forecast.nil?
    return :storm if forecast.rain_mm.to_f >= 30
    return :rain if forecast.rain_mm.to_f >= 10
    return :rain if forecast.rain_mm.to_f >= 1
    return :heat if forecast.temp_max.to_f >= 35
    return :wind if forecast.wind_kmh.to_f >= 60

    forecast.rain_probability.to_i >= 40 ? :cloud : :sun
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

  def day_name(date)
    return "hoje" if date == Date.current
    return "amanhã" if date == Date.current + 1

    I18n.l(date, format: "%A (%d/%m)")
  end

  def alert_title(alert)
    { "chuva" => "Alerta de chuva forte", "vento" => "Alerta de vento forte", "calor" => "Alerta de calor" }
      .fetch(alert.kind, "Alerta")
  end

  # ---- Pessoa 2: orientações do relatório do dia ----
  STRONG_RAIN_MM = 30.0
  STRONG_WIND_KMH = 60.0

  def guidance_for(forecast)
    return normal_day_guidance unless forecast
    return strong_rain_guidance if forecast.rain_mm.to_f >= STRONG_RAIN_MM
    return strong_wind_guidance if forecast.wind_kmh.to_f >= STRONG_WIND_KMH

    normal_day_guidance
  end

  def extreme_heat?(forecast)
    forecast&.temp_max.present? && forecast.temp_max > 35
  end

  def heat_guidance
    [
      "Beba água com frequência, mesmo sem sentir sede.",
      "Evite sol e esforço intenso entre 10h e 16h; procure sombra e use roupas leves.",
      "Ventile a casa no início da manhã e à noite. Durante o pico de calor, feche cortinas se o ar externo estiver mais quente.",
      "Redobre a atenção com pessoas idosas, bebês, crianças e animais; ofereça água e mantenha todos em local fresco.",
      "Tontura, dor de cabeça, náusea, fraqueza, pele muito quente, confusão ou desmaio podem indicar problema causado pelo calor.",
      "Em caso de confusão, desmaio, convulsão, corpo muito quente ou suspeita de insolação, ligue imediatamente para o SAMU 192.",
      "Enquanto aguarda ajuda, leve a pessoa a um local fresco e aplique panos com água fresca no corpo. Não ofereça líquidos se ela estiver inconsciente ou confusa."
    ]
  end

  private

  def strong_rain_guidance
    {
      title: "Chuva forte: proteja-se",
      icon: :storm,
      items: [
        "Evite áreas alagadas, encostas e margens de rios.",
        "Não atravesse ruas com correnteza, a pé ou de carro.",
        "Separe documentos e remédios e acompanhe os avisos oficiais."
      ]
    }
  end

  def strong_wind_guidance
    {
      title: "Ventania: fique em local seguro",
      icon: :wind,
      items: [
        "Afaste-se de árvores, postes, placas e estruturas soltas.",
        "Feche portas e janelas sem se expor ao lado de fora.",
        "Evite usar aparelhos ligados à tomada durante tempestades."
      ]
    }
  end

  def normal_day_guidance
    {
      title: "Dia sem alerta importante",
      icon: :check,
      items: [
        "Siga sua rotina e acompanhe as próximas atualizações.",
        "Mantenha o checklist de emergência em dia."
      ]
    }
  end
end
