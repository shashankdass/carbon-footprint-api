class CreateAlternativeProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :alternative_products do |t|
      t.references :product, null: false, foreign_key: true
      t.string :name
      t.string :category
      t.text :description
      t.decimal :co2_emissions_kg
      t.decimal :improvement_percentage
      t.string :image_url

      t.timestamps
    end
  end
end
