class CreateTastingNotes < ActiveRecord::Migration[8.1]
  def change
    create_table :tasting_notes do |t|
      t.references :meetup_wine, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.text :body
      t.integer :score, null: false

      t.timestamps
    end

    add_index :tasting_notes, [ :meetup_wine_id, :user_id ], unique: true
  end
end
