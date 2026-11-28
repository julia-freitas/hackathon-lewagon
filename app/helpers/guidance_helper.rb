# Pessoa 2: textos de "o que fazer" por tipo de evento (cenários 2.2, 2.3)
module GuidanceHelper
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
      icon: "⛈️",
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
      icon: "💨",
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
      icon: "✓",
      items: [
        "Siga sua rotina e acompanhe as próximas atualizações.",
        "Mantenha o checklist de emergência em dia."
      ]
    }
  end
end
