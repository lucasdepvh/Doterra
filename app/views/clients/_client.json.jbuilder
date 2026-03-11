json.extract! client, :id, :first_name, :phone, :cep, :street, :email, :cpf, :city_id, :created_at, :updated_at
json.url client_url(client, format: :json)
