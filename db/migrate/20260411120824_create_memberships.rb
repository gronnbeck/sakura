class CreateMemberships < ActiveRecord::Migration[8.1]
  def change
    create_table :memberships do |t|
      t.references :wine_club, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :role, null: false, default: "regular"
      t.string :status, null: false, default: "invited"

      t.timestamps
    end

    add_index :memberships, [ :wine_club_id, :user_id ], unique: true
  end
end
