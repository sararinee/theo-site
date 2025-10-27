class ConsolidateOldLikesIntoLikes < ActiveRecord::Migration[8.0]
  def up
    return unless column_exists?(:notes, :old_likes)

    add_column :notes, :likes, :integer, default: 0, null: false unless column_exists?(:notes, :likes)

    execute <<~SQL
      UPDATE notes
      SET likes = CASE
                    WHEN old_likes IS NULL THEN likes
                    WHEN likes     IS NULL THEN old_likes
                    WHEN old_likes >  likes THEN old_likes
                    ELSE likes
                  END;
    SQL

    remove_column :notes, :old_likes
  end

  def down
    add_column :notes, :old_likes, :integer unless column_exists?(:notes, :old_likes)
  end
end
