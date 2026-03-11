class CreateHistoryPayments < ActiveRecord::Migration[5.2]
  def change
    create_table :history_payments do |t|
      t.references :user, foreign_key: true
      t.boolean :billed
      t.string :day_payment
      t.datetime :payment_day
      
      t.timestamps
    end
  end
end
