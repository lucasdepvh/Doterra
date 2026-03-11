json.extract! user, :id, :name, :phone, :cpf, :cep, :status, :day_payment, :addres, :neighborhood, :city_id, :type_user_id, :type_payment_id, :created_at, :updated_at
json.url user_url(user, format: :json)
