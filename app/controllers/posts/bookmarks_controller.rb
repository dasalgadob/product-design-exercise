module Posts
  class BookmarksController < ApplicationController
    before_action :set_post

    def create
      @bookmark = @post.build_bookmark(name: params[:name])

      if @bookmark.save
        respond_to do |format|
          format.turbo_stream
          format.html { redirect_to @post }
        end
      else
        redirect_back(fallback_location: @post, alert: @bookmark.errors.full_messages.join(", "))
      end
    end

    def update
      @bookmark = @post.bookmark
      @bookmark.update(name: params[:name])

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_back(fallback_location: @post) }
      end
    end

    def destroy
      @bookmark = @post.bookmark
      @bookmark.destroy
      @post.reload

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @post }
      end
    end

    private

    def set_post
      @post = Post.find(params[:post_id])
    end
  end
end
