# Pessoa 1 (cenários 1.2 e 1.3) - cria alertas a partir de "Cuidado" (laranja) e avisa quem mora no bairro.
class AlertCreator
  ALERT_LEVELS = %w[laranja vermelho].freeze

  def self.call(scope = Forecast.where(date: Date.current..))
    created = 0
    scope.includes(:neighborhood).find_each do |forecast|
      next unless ALERT_LEVELS.include?(forecast.level)

      created += 1 if create_for(forecast)
    end
    created
  end

  # Devolve o alerta novo, ou nil se já existia um igual
  def self.create_for(forecast)
    alert = forecast.neighborhood.alerts.find_or_initialize_by(kind: kind_for(forecast), starts_on: forecast.date)
    is_new = alert.new_record?
    alert.level = forecast.level
    alert.save!
    AlertNotifier.call(alert) if is_new
    is_new ? alert : nil
  end

  def self.kind_for(forecast)
    return "calor" if forecast.temp_max.to_f >= 38 && forecast.rain_mm.to_f < 35
    return "vento" if forecast.wind_kmh.to_f >= 60 && forecast.rain_mm.to_f < 35

    "chuva"
  end
end
