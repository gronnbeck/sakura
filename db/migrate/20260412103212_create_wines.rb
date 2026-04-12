class CreateWines < ActiveRecord::Migration[8.1]
  def change
    create_table :wines do |t|
      t.string :name, null: false
      t.string :region
      t.string :grape
      t.integer :vintage

      t.timestamps
    end
  end
end
