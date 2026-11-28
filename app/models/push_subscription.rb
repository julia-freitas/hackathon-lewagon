# Pessoa 6 (cenário 6.1)
class PushSubscription < ApplicationRecord
  belongs_to :user

  validates :endpoint, :p256dh, :auth, presence: true
  validates :endpoint, uniqueness: true

  def to_webpush_keys
    { p256dh: p256dh, auth: auth }
  end
end
