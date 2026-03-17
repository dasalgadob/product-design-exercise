namespace :bookmarks do
  desc "Backfill and normalize positions on all bookmarks"
  task backfill_positions: :environment do
    updated = 0
    Bookmark.order(:position, :created_at).each_with_index do |bookmark, index|
      if bookmark.position != index
        bookmark.update_column(:position, index)
        updated += 1
      end
    end
    puts "Updated #{updated} bookmarks with sequential positions."
  end
end
