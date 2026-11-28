# Pessoa 1: bin/rails forecasts:update
namespace :forecasts do
  desc "Busca a previsão real e cria os alertas"
  task update: :environment do
    ForecastUpdater.call
    AlertCreator.call
  end

  # Pessoa 1: bin/rails forecasts:status
  # Mostra, por bairro, quando a previsão foi atualizada e os próximos 7 dias.
  # Útil na apresentação e para conferir o cenário 1.4 ("atualizada às HH:MM").
  desc "Mostra a previsão gravada e os alertas de cada bairro"
  task status: :environment do
    Neighborhood.order(:name).each do |bairro|
      previsoes = bairro.forecasts.where(date: Date.current..).order(:date).limit(7)
      ultima = previsoes.maximum(:fetched_at)
      atualizada = ultima ? I18n.l(ultima, format: "%d/%m às %H:%M") : "nunca"

      puts "\n#{bairro.name} (atualizada #{atualizada})"
      previsoes.each do |f|
        puts format("  %-10s %5.1f mm %4s%%  %4.1f–%4.1f °C  %s",
                    I18n.l(f.date, format: "%a %d/%m"), f.rain_mm.to_f, f.rain_probability,
                    f.temp_min.to_f, f.temp_max.to_f, f.level)
      end

      bairro.alerts.where(starts_on: Date.current..).order(:starts_on).each do |a|
        puts "  ⚠ alerta de #{a.kind} em #{I18n.l(a.starts_on, format: '%d/%m')} (#{a.level})"
      end
    end
  end
end
