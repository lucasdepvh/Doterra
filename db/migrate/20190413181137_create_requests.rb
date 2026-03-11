class CreateRequests < ActiveRecord::Migration[5.2]
  def change
    create_table :requests do |t|
      t.references :catalog, foreign_key: true
      t.references :client, foreign_key: true
      t.references :user, foreign_key: true
      t.references :category, foreign_key: true

      t.string :description
      t.boolean :status
      t.boolean :billed
      t.integer :amount
      t.date :time
      t.datetime :date_billed

      t.timestamps
    end
  end
end
