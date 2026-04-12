class CreateMeetups < ActiveRecord::Migration[8.1]
  def change
    create_table :meetups do |t|
      t.references :wine_club, null: false, foreign_key: true
      t.references :creator, null: false, foreign_key: { to_table: :users }
      t.string :title, null: false
      t.string :location
      t.text :description
      t.datetime :starts_at, null: false

      t.timestamps
    end
  end
end
