# Pessoa 2 - checklist (cenário 2.4)
class ChecklistsController < ApplicationController
  def show
    @alert = current_user.neighborhood&.alerts&.order(created_at: :desc, starts_on: :desc, id: :desc)&.first
    @items = ChecklistItem.ordered.to_a
    @checks_by_item_id = if @alert
      current_user.checks.where(alert: @alert, checklist_item: @items).index_by(&:checklist_item_id)
    else
      {}
    end

    @checked_count = @checks_by_item_id.values.count(&:checked?)
    @percentage = @items.empty? ? 0 : ((@checked_count.to_f / @items.size) * 100).round
  end
end
