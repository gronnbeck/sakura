class AddInviteCodeToWineClubs < ActiveRecord::Migration[8.1]
  def change
    add_column :wine_clubs, :invite_code, :string
    add_index :wine_clubs, :invite_code, unique: true
  end
end
