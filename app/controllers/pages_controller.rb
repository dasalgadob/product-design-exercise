class PagesController < ApplicationController
  def home
    @total_posts = Post.count
    @recent_posts = Post.includes(:bookmark).order(created_at: :desc).limit(3)
    @bookmarks = Bookmark.ordered.includes(:bookmarkable)
  end
end
