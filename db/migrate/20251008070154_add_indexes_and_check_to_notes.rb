class AddIndexesAndCheckToNotes < ActiveRecord::Migration[8.0]
  def change
    add_index :notes, :mood unless index_exists?(:notes, :mood)
    add_index :notes, :created_at unless index_exists?(:notes, :created_at)
    add_index :notes, :likes unless index_exists?(:notes, :likes)

    add_check_constraint :notes, "likes >= 0", name: "notes_likes_non_negative" \
      unless check_constraint_exists?(:notes, name: "notes_likes_non_negative")
  end
end
