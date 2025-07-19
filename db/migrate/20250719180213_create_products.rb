class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string :name
      t.string :category
      t.string :barcode
      t.text :description
      t.string :image_url

      t.timestamps
    end
  end
end
