class CreateMeetupWines < ActiveRecord::Migration[8.1]
  def change
    create_table :meetup_wines do |t|
      t.references :meetup, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.references :wine, null: false, foreign_key: true

      t.timestamps
    end

    add_index :meetup_wines, [ :meetup_id, :user_id, :wine_id ], unique: true
  end
end
