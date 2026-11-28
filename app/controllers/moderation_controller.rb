# Pessoa 4 - painel de moderação (cenário 4.5)
class ModerationController < ApplicationController
  before_action :require_admin!

  def index
    @posts = Post.hidden_by_reports.includes(:user, :neighborhood, photo_attachment: :blob).recent_first
  end

  def restore
    post = Post.find(params[:id])
    post.restore!
    redirect_to moderation_path, notice: "Post restaurado no mural.", status: :see_other
  end

  private

  def require_admin!
    redirect_to root_path, alert: "Área só para moderadores." unless current_user.admin?
  end
end
