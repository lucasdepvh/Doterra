class CreateClients < ActiveRecord::Migration[5.2]
  def change
    create_table :clients do |t|
      t.string :name
      t.string :phone
      t.string :cpf
      t.string :cep
      t.date :birth
      t.string :street
      t.string :email
      t.string :cpf
      t.references :city, foreign_key: true
      t.references :user, foreign_key: true
      t.string :complemento, limit: 70
      t.string :neighborhood, limit: 70

      t.timestamps
    end
  end
end
