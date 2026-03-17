class BookmarksController < ApplicationController
  before_action :set_bookmark

  def move_up
    @bookmark.move_up
    redirect_back(fallback_location: root_path)
  end

  def move_down
    @bookmark.move_down
    redirect_back(fallback_location: root_path)
  end

  private

  def set_bookmark
    @bookmark = Bookmark.find(params[:id])
  end
end