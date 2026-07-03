class CreateCars < ActiveRecord::Migration[8.1]
  def change
    create_table :cars do |t|
      t.references :user, null: false, foreign_key: true
      t.references :brand, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true
      t.references :location, null: false, foreign_key: true
      t.string :title, null: false
      t.text :description
      t.decimal :price, precision: 12, scale: 2, null: false
      t.integer :year
      t.integer :mileage
      t.string :status, null: false, default: "draft"
      t.boolean :is_featured, null: false, default: false
      t.string :slug, null: false
      t.integer :current_horsepower

      t.timestamps
    end

    add_index :cars, :slug, unique: true
  end
end
