require "test_helper"
require "minitest/mock"

class AlertCreatorTest < ActiveSupport::TestCase
  setup do
    # os fixtures já têm um alerta de chuva hoje no Rocinha; limpamos para testar do zero
    Check.delete_all
    Alert.delete_all
  end

  test "cria alertas de chuva e calor e avisa o notificador uma vez por alerta" do
    notified = []
    created = AlertCreator.stub(:notify, ->(alert) { notified << alert }) do
      AlertCreator.call(log: ->(_) { })
    end

    assert_equal 2, created
    assert_equal %w[calor chuva], Alert.order(:kind).pluck(:kind)
    assert_equal 2, notified.size
    assert Alert.all.all? { |alert| alert.level == "vermelho" }
  end

  test "não duplica alertas nem avisa de novo" do
    AlertCreator.stub(:notify, ->(_) { }) { AlertCreator.call(log: ->(_) { }) }

    notified = []
    created = AlertCreator.stub(:notify, ->(alert) { notified << alert }) do
      AlertCreator.call(log: ->(_) { })
    end

    assert_equal 0, created
    assert_empty notified
    assert_equal 2, Alert.count
  end
end
