class CreateAttendances < ActiveRecord::Migration[8.1]
  def change
    create_table :attendances do |t|
      t.references :meetup, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :status, null: false, default: "going"

      t.timestamps
    end

    add_index :attendances, [ :meetup_id, :user_id ], unique: true
  end
end
