class Bookmark < ApplicationRecord
  belongs_to :bookmarkable, polymorphic: true

  validates :bookmarkable_id, uniqueness: { scope: [:bookmarkable_type], message: "has already been bookmarked" }
  validates :name, length: { maximum: 100 }, allow_blank: true

  before_create :set_default_position

  scope :ordered, -> { order(position: :asc, created_at: :desc) }

  def display_name
    name.presence || bookmarkable.title
  end

  def move_up
    above = Bookmark.where("position < ?", position).order(position: :desc).first
    return unless above

    swap_positions_with(above)
  end

  def move_down
    below = Bookmark.where("position > ?", position).order(position: :asc).first
    return unless below

    swap_positions_with(below)
  end

  private

  def set_default_position
    self.position ||= 0
    Bookmark.where("position >= ?", self.position).update_all("position = position + 1")
  end

  def swap_positions_with(other)
    self.class.transaction do
      my_position = position
      update!(position: other.position)
      other.update!(position: my_position)
    end
  end
end
