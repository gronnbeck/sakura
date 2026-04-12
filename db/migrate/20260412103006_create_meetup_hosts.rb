class CreateMeetupHosts < ActiveRecord::Migration[8.1]
  def change
    create_table :meetup_hosts do |t|
      t.references :meetup, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end

    add_index :meetup_hosts, [ :meetup_id, :user_id ], unique: true
  end
end
