class ConsultantsController < ApplicationController
  before_action :set_consultant, only: [:show, :edit, :update, :destroy]
  include ApplicationHelper
  # GET /consultants
  # GET /consultants.json
  def index
    @consultants = Request.includes(:user).where("users.dependent_id = ?", current_user.id).references(:user).all
    @total = []
    @consultants.each do |request|
      @total.push(request.product.price * request.amount)
    end
  end

  def all
    @consultants = User.where(dependent_id: current_user.id).all

  end


  # GET /consultants/new
  def new
    @user = User.new
  end


  private

  # Use callbacks to share common setup or constraints between actions.
  def set_consultant
    @consultant = Consultant.find(params[:id])
  end

  # Never trust parameters from the scary internet, only allow the white list through.
  def consultant_params
    params.require(:consultant).permit(:name, :phone, :cep, :street, :email, :cpf, :city_id, :status, :last_request, :complemento, :neighborhood)
  end
end
