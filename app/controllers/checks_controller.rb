class ChecksController < ApplicationController
  def update
    alert = current_user.neighborhood&.alerts&.order(created_at: :desc, starts_on: :desc, id: :desc)&.first
    return render_missing_alert unless alert

    item = ChecklistItem.find(params[:checklist_item_id])
    check = current_user.checks.find_or_initialize_by(alert: alert, checklist_item: item)
    check.update!(checked: ActiveModel::Type::Boolean.new.cast(check_params[:checked]))

    total = ChecklistItem.count
    checked_count = current_user.checks.where(alert: alert, checked: true).count
    percentage = total.zero? ? 0 : ((checked_count.to_f / total) * 100).round

    respond_to do |format|
      format.json { render json: { checked: check.checked?, checked_count: checked_count, total: total, percentage: percentage } }
      format.html { redirect_to checklist_path, notice: "Checklist atualizado." }
    end
  rescue ActiveRecord::RecordNotUnique
    retry
  end

  private

  def check_params
    params.require(:check).permit(:checked)
  end

  def render_missing_alert
    respond_to do |format|
      format.json { render json: { error: "Nenhum alerta disponível." }, status: :unprocessable_entity }
      format.html { redirect_to checklist_path, alert: "Nenhum alerta disponível para este checklist." }
    end
  end
end
