class CreateCarImages < ActiveRecord::Migration[8.1]
  def change
    create_table :car_images do |t|
      t.references :car, null: false, foreign_key: true
      t.integer :position, null: false, default: 0

      t.timestamps
    end

    add_index :car_images, [ :car_id, :position ]
  end
end
