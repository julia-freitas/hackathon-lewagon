require "test_helper"

class PushSubscriptionsControllerTest < ActionDispatch::IntegrationTest
  setup { sign_in users(:beatriz) }

  test "guarda a inscrição da pessoa" do
    assert_difference("PushSubscription.count", 1) do
      post push_subscriptions_path, params: { endpoint: "https://push.example/abc", p256dh: "chave", auth: "segredo" }
    end

    assert_response :created
    assert_equal users(:beatriz), PushSubscription.find_by!(endpoint: "https://push.example/abc").user
  end

  test "não duplica o mesmo endpoint" do
    2.times { post push_subscriptions_path, params: { endpoint: "https://push.example/abc", p256dh: "a", auth: "b" } }

    assert_equal 1, PushSubscription.where(endpoint: "https://push.example/abc").count
  end

  test "recusa inscrição incompleta" do
    assert_no_difference("PushSubscription.count") do
      post push_subscriptions_path, params: { endpoint: "https://push.example/x" }
    end
    assert_response :unprocessable_entity
  end
end
