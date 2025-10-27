class RenameLikeToLikesInNotes < ActiveRecord::Migration[8.0]
  def change
    rename_column :notes, :Likes, :old_likes
    add_column :notes, :likes, :integer, default: 0, null: false
  end
end
