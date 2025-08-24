class CreateNotes < ActiveRecord::Migration[8.0]
  def change
    create_table :notes do |t|
      t.string :content
      t.string :mood

      t.timestamps
    end
  end
end
