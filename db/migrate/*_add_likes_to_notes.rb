class RenameLikeToLikesInNotes < ActiveRecord::Migration[8.0]
  def change
    rename_column :notes, :like, :likes
  end
end
