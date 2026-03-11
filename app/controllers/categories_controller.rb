class CategoriesController < ApplicationController
  def products
    requests = Catalog.where(category_id: params[:id], user_id: current_user.id)
    respond_to { |format| format.json { render json: requests.map {|requests| {id: requests.id, name: requests.name} } } }
  end
end