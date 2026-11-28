module ForecastPresentationHelper
  WEEKDAY_NAMES = %w[domingo segunda-feira terça-feira quarta-feira quinta-feira sexta-feira sábado].freeze
  MONTH_NAMES = %w[janeiro fevereiro março abril maio junho julho agosto setembro outubro novembro dezembro].freeze

  LEVELS = {
    "verde" => { label: "Normal", icon: :check, css: "level-green" },
    "amarelo" => { label: "Atenção", icon: :warning, css: "level-yellow" },
    "laranja" => { label: "Alerta", icon: :warning, css: "level-orange" },
    "vermelho" => { label: "Alerta máximo", icon: :warning, css: "level-red" }
  }.freeze

  UNKNOWN_LEVEL = { label: "Nível não informado", icon: :question, css: "level-unknown" }.freeze

  def level_presentation(level)
    LEVELS.fetch(level.to_s, UNKNOWN_LEVEL)
  end

  def level_label(level)
    level_presentation(level)[:label]
  end

  def level_icon(level)
    icon(level_presentation(level)[:icon])
  end

  def level_css_class(level)
    level_presentation(level)[:css]
  end

  def weather_presentation(forecast)
    return { label: "Previsão indisponível", icon: :question } unless forecast
    return { label: "Chuva forte", icon: :storm } if forecast.rain_mm.to_f >= 30
    return { label: "Ventania", icon: :wind } if forecast.wind_kmh.to_f >= 60
    return { label: "Calor extremo", icon: :heat } if forecast.temp_max.present? && forecast.temp_max > 35
    return { label: "Chuva", icon: :rain } if forecast.rain_mm.to_f.positive? || forecast.rain_probability.to_i >= 40

    { label: "Sol", icon: :sun }
  end

  def weather_icon(forecast)
    icon(weather_presentation(forecast)[:icon])
  end

  def weather_label(forecast)
    weather_presentation(forecast)[:label]
  end

  def metric_value(value, unit: nil)
    return "Não informado" if value.nil?

    "#{value}#{unit}"
  end

  def scope2_weekday(date)
    WEEKDAY_NAMES.fetch(date.wday)
  end

  def scope2_short_date(date)
    date.strftime("%d/%m/%Y")
  end

  def scope2_long_date(date)
    "#{date.day} de #{MONTH_NAMES.fetch(date.month - 1)} de #{date.year}"
  end
end
