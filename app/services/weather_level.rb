# Pessoa 1: limites de chuva e calor, definidos só aqui.
# Usa os níveis que já existem em Forecast::LEVELS:
#   verde    = normal
#   amarelo  = atenção  (chuva >= 15 mm ou máxima >= 32 °C)
#   vermelho = alerta   (chuva >= 30 mm ou máxima > 35 °C)
# Valores faltando (nil) contam como tranquilos.
class WeatherLevel
  RAIN_ATTENTION_MM = 15
  RAIN_ALERT_MM = 30
  HEAT_ATTENTION_C = 32
  HEAT_ALERT_C = 35 # alerta só ACIMA de 35 °C

  def self.rain_alert?(rain_mm)
    rain_mm.present? && rain_mm >= RAIN_ALERT_MM
  end

  def self.heat_alert?(temp_max)
    temp_max.present? && temp_max > HEAT_ALERT_C
  end

  def self.for(rain_mm:, temp_max:)
    return "vermelho" if rain_alert?(rain_mm) || heat_alert?(temp_max)
    return "amarelo" if (rain_mm.present? && rain_mm >= RAIN_ATTENTION_MM) ||
                        (temp_max.present? && temp_max >= HEAT_ATTENTION_C)

    "verde"
  end
end
