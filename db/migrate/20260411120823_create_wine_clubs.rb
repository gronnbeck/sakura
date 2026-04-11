class CreateWineClubs < ActiveRecord::Migration[8.1]
  def change
    create_table :wine_clubs do |t|
      t.string :name, null: false

      t.timestamps
    end
  end
end
