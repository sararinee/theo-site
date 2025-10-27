class AddLikesToNotes < ActiveRecord::Migration[8.0]
  def up
    if column_exists?(:notes, :likes)
      change_column_default :notes, :likes, 0
      execute "UPDATE notes SET likes = 0 WHERE likes IS NULL"
      change_column_null :notes, :likes, false
    else
      add_column :notes, :likes, :integer, default: 0, null: false
    end
  end

  def down
    remove_column :notes, :likes if column_exists?(:notes, :likes)
  end
end
