class CreateCatalogs < ActiveRecord::Migration[5.2]
  def change
    create_table :catalogs do |t|
      t.references :category, foreign_key: true
      t.string :name
      t.decimal :price, precision: 9, scale: 2
      t.string :description
      t.references :user, foreign_key: true
      t.references :product, foreign_key: true
      t.timestamps
    end
  end
end
