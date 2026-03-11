class CreateJoinTableRequestsProducts < ActiveRecord::Migration[5.2]
  def change
    create_join_table :requests, :products do |t|
      # t.index [:request_id, :product_id]
      # t.index [:product_id, :request_id]
    end
  end
end
