# Pessoa 1: bin/rails forecasts:update
namespace :forecasts do
  desc "Busca a previsão real e cria os alertas"
  task update: :environment do
    ForecastUpdater.call
    AlertCreator.call
  end
end
