class CreateUsers < ActiveRecord::Migration[5.2]
  def change
    create_table :users do |t|
      t.string :name
      t.string :phone
      t.string :cpf
      t.string :cep
      t.boolean :status
      t.integer :day_payment
      t.string :addres
      t.date :birth
      t.boolean :situation
      t.string :neighborhood
      t.integer :dependent_id
      t.references :city, foreign_key: true
      t.references :type_user, foreign_key: true
      t.references :type_payment, foreign_key: true
      t.timestamps
    end
  end
end
