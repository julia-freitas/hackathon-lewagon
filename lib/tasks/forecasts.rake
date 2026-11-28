# Pessoa 1: bin/rails forecasts:update (agendar 1 vez por dia no deploy)
namespace :forecasts do
  desc "Busca a previsão real na Open-Meteo e cria os alertas"
  task update: :environment do
    result = ForecastUpdater.call
    created = AlertCreator.call
    puts "Bairros atualizados: #{result[:updated]}. Falharam: #{result[:failed].presence&.join(', ') || 'nenhum'}. Alertas novos: #{created}."
  end
end
