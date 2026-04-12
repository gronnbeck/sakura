class CreateCellarEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :cellar_entries do |t|
      t.references :wine_club, null: false, foreign_key: true
      t.references :wine, null: false, foreign_key: true
      t.references :holder, null: false, foreign_key: { to_table: :users }
      t.integer :quantity, null: false, default: 1

      t.timestamps
    end
  end
end
