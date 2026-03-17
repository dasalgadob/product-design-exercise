class Post < ApplicationRecord
  has_one :bookmark, as: :bookmarkable, dependent: :destroy

  validates :title, presence: true
  validates :body, presence: true

  def bookmarked?
    bookmark.present?
  end
end
