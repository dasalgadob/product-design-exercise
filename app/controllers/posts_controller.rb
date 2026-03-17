class PostsController < ApplicationController
  before_action :set_post, only: [ :show, :edit, :update, :destroy ]

  def index
    @posts = Post.includes(:bookmark).order(created_at: :desc)
  end

  def show
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)

    if @post.save
      redirect_to @post, notice: "Post was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      handle_bookmark_params
      redirect_to @post, notice: "Post was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path, notice: "Post was successfully deleted."
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.expect(post: [ :title, :body ])
  end

  def handle_bookmark_params
    return unless params.key?(:bookmark_active)

    if params[:bookmark_active] == "1"
      name = params[:bookmark_name].presence
      if @post.bookmark
        @post.bookmark.update(name: name)
      else
        @post.create_bookmark(name: name)
      end
    elsif params[:bookmark_active] == "0" && @post.bookmarked?
      @post.bookmark.destroy
    end
  end
end
