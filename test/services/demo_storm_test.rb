require "test_helper"
require "minitest/mock"

class DemoStormTest < ActiveSupport::TestCase
  test "ajusta a previsão de hoje, cria alerta vermelho e notifica" do
    neighborhood = neighborhoods(:rocinha)
    notified = []

    alert = AlertNotifier.stub(:call, ->(a) { notified << a }) do
      DemoStorm.call(neighborhood)
    end

    forecast = neighborhood.forecasts.find_by!(date: Date.current)
    assert_equal "vermelho", forecast.level
    assert_equal 80, forecast.rain_mm
    assert_equal [ alert ], notified
    assert_equal "chuva", alert.kind
    assert_equal "vermelho", alert.level
  end

  test "o alerta continua salvo se o notificador falhar" do
    assert_difference("Alert.count", 1) do
      AlertNotifier.stub(:call, ->(_) { raise "falhou" }) { DemoStorm.call(neighborhoods(:rocinha)) }
    end
  end
end
