class CreateBrands < ActiveRecord::Migration[8.1]
  def change
    create_table :brands do |t|
      t.string :name, null: false
      t.integer :base_horsepower

      t.timestamps
    end

    add_index :brands, :name, unique: true
  end
end
