class Check < ApplicationRecord
  belongs_to :user
  belongs_to :checklist_item
  belongs_to :alert

  validates :checked, inclusion: { in: [ true, false ] }
  validates :checklist_item_id, uniqueness: { scope: [ :user_id, :alert_id ] }
  validate :user_and_alert_share_neighborhood

  private

  def user_and_alert_share_neighborhood
    return if user.nil? || alert.nil?
    return if user.neighborhood_id.present? && user.neighborhood_id == alert.neighborhood_id

    errors.add(:alert, "deve pertencer ao bairro da pessoa")
  end
end
