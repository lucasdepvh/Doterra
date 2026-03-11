json.extract! request, :id, :catalog_id, :client_id, :user_id, :description, :status, :billed, :created_at, :updated_at
json.url request_url(request, format: :json)
