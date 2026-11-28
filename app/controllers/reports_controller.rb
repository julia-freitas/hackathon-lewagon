# Pessoa 4 - denúncias (cenário 4.3)
class ReportsController < ApplicationController
  def create
    post = Post.find(params[:post_id])
    report = Report.new(user: current_user, post: post)

    if report.save
      redirect_to posts_path(neighborhood_id: post.neighborhood_id),
                  notice: "Obrigado. A denúncia foi registrada.", status: :see_other
    else
      redirect_to posts_path(neighborhood_id: post.neighborhood_id),
                  alert: report.errors.full_messages.to_sentence, status: :see_other
    end
  end
end
