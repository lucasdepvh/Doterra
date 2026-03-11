class CreateStocks < ActiveRecord::Migration[5.2]
  def change
    create_table :stocks do |t|
      t.string :quantities
      t.references :catalog, foreign_key: true

      t.timestamps
    end
  end
end
