class CreateLocations < ActiveRecord::Migration[8.1]
  def change
    create_table :locations do |t|
      t.string :city, null: false
      t.string :region, null: false
      t.string :country, null: false

      t.timestamps
    end

    add_index :locations, [ :city, :region, :country ], unique: true
  end
end
