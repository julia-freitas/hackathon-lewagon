# Pessoa 4 - mural (cenários 4.1 a 4.4)
class PostsController < ApplicationController
  before_action :set_post, only: %i[show edit update destroy]
  before_action :require_author!, only: %i[edit update]
  before_action :require_author_or_admin!, only: :destroy

  def index
    @neighborhoods = Neighborhood.order(:name)
    @neighborhood = selected_neighborhood
    @posts = Post.visible
                 .where(neighborhood: @neighborhood)
                 .includes(:user, :neighborhood, photo_attachment: :blob)
                 .recent_first
  end

  def show
    return if !@post.hidden? || @post.deletable_by?(current_user)

    redirect_to posts_path, alert: "Este post foi escondido por denúncias."
  end

  def new
    @post = Post.new(neighborhood: current_user.neighborhood, street: current_user.street)
  end

  def create
    @post = Post.new(post_params.merge(user: current_user))
    if @post.save
      redirect_to posts_path(neighborhood_id: @post.neighborhood_id), notice: "Post publicado."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    @post.photo.purge_later if params.dig(:post, :remove_photo) == "1"
    if @post.update(post_params)
      redirect_to posts_path(neighborhood_id: @post.neighborhood_id), notice: "Post atualizado."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    neighborhood_id = @post.neighborhood_id
    @post.destroy
    redirect_to posts_path(neighborhood_id: neighborhood_id), notice: "Post apagado.", status: :see_other
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def selected_neighborhood
    Neighborhood.find_by(id: params[:neighborhood_id]) ||
      current_user.neighborhood ||
      Neighborhood.order(:name).first
  end

  def post_params
    params.require(:post).permit(:content, :street, :neighborhood_id, :photo)
  end

  def require_author!
    return if @post.editable_by?(current_user)

    redirect_to posts_path, alert: "Só quem escreveu pode editar este post."
  end

  def require_author_or_admin!
    return if @post.deletable_by?(current_user)

    redirect_to posts_path, alert: "Só quem escreveu ou um moderador pode apagar este post."
  end
end
