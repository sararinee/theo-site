class DropOldLikesFromNotes < ActiveRecord::Migration[8.0]
  def up
    remove_column :notes, :old_likes if column_exists?(:notes, :old_likes)
  end

  def down
    add_column :notes, :old_likes, :integer unless column_exists?(:notes, :old_likes)
  end
end
