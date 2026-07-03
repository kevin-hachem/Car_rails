class CreateCarSpecs < ActiveRecord::Migration[8.1]
  def change
    create_table :car_specs do |t|
      t.references :car, null: false, foreign_key: true
      t.string :key, null: false
      t.string :value, null: false

      t.timestamps
    end

    add_index :car_specs, [ :car_id, :key ]
  end
end
