# Ponto de encontro entre o escopo 1 (alertas) e o escopo 6 (notificações).
# O escopo 1 chama AlertNotifier.call(alert) sempre que cria um alerta.
# O escopo 6 preenche este método para enviar o Web Push (cenário 6.1).
class AlertNotifier
  VAPID_SUBJECT = "mailto:contato@alertaclima.app"

  def self.call(alert)
    new(alert).call
  end

  def initialize(alert)
    @alert = alert
  end

  def call
    return unless vapid_configured?

    subscriptions_for_neighborhood.find_each { |subscription| send_push(subscription) }
  end

  private

  attr_reader :alert

  def vapid_configured?
    ENV["VAPID_PUBLIC_KEY"].present? && ENV["VAPID_PRIVATE_KEY"].present?
  end

  def subscriptions_for_neighborhood
    PushSubscription.joins(:user).where(users: { neighborhood_id: alert.neighborhood_id })
  end

  def send_push(subscription)
    WebPush.payload_send(
      message: payload,
      endpoint: subscription.endpoint,
      p256dh: subscription.p256dh,
      auth: subscription.auth,
      vapid: {
        subject: VAPID_SUBJECT,
        public_key: ENV["VAPID_PUBLIC_KEY"],
        private_key: ENV["VAPID_PRIVATE_KEY"]
      }
    )
  rescue WebPush::ExpiredSubscription, WebPush::InvalidSubscription
    subscription.destroy
  rescue StandardError => e
    Rails.logger.error("[AlertNotifier] Falha ao enviar push (subscription #{subscription.id}): #{e.class} #{e.message}")
  end

  def payload
    JSON.generate(title: title, body: body, path: "/")
  end

  def title
    "Alerta de #{alert.kind} em #{alert.neighborhood.name}"
  end

  def body
    "Nível #{alert.level}. Veja o que fazer no app."
  end
end
