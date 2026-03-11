# frozen_string_literal: true

class UsersController < ApplicationController
  before_action :set_user, only: [:show, :edit, :update, :destroy]

  # GET /users
  # GET /users.json
  def index
    if current_user.type_user_id == 1
      @users = User.where(type_user_id: [2, 3], situation: true).all
    end

    if current_user.type_user_id == 2 || current_user.type_user_id == 3
      redirect_to root_path
    end
  end

  def index_user_incoming
    if current_user.type_user_id == 1
      @users = User.where(type_user_id: 3, situation: false, status: false).all
    end
    if current_user.type_user_id == 2 || current_user.type_user_id == 3
      redirect_to requests_path
    end
  end

  # GET /users/1
  # GET /users/1.json
  def show;
  end

  # GET /users/new
  def new
    @user = User.new
    @type_payment = TypePayment.all
  end

  def history_by_user
    @user_name = User.where(id: params[:id]).take
    @user = HistoryPayment.where(user_id: params[:id]).all
  end

  def history
    if current_user.type_user_id == 1
      @user = HistoryPayment.all
    else
      @user = HistoryPayment.where(user_id: current_user).all
    end
  end

  def change_payment_day
    @user = User.find(params[:id])
  end

  def update_payment_day
    user = User.where(id: params[:user_id])
    if user.update(type_payment_id: params[:user][:type_payment_id], day_payment: params[:user][:day_payment])
      redirect_to index_user_incoming_path
    else
      redirect_to change_payment_day_path(params[:user_id])
    end
  end

  # GET /users/1/edit
  def edit; end

  def payment_user
    HistoryPayment.create(user_id: params[:id], billed: true, payment_day: Time.now)
    flash[:success] = 'Pagamento realizado!'
    redirect_to history_path
  end

  def disable_use
    
    User.where(id: params[:id]).update(status: false)
    redirect_to listing_user_path
  end

  def enable_use
    user = User.find(params[:id])
    user.update(status: true, situation: true)
    redirect_to listing_user_path
  end

  def payment_user_not
    HistoryPayment.create(user_id: params[:id], billed: false, payment_day: Time.now)
    flash[:warning] = 'Pagamento não realizado!'

    redirect_to history_path
  end

  def create #caputra os dados do novo consulto vinculado ao diretor
    #verificar quantos consultor tem cadastrado e bloquear caso cadastre mais
    @user = User.new(user_params.merge(password: '123456', type_user_id: 2, dependent_id: current_user.id, situation: true))
    if @user.save
      flash[:success] = "Diretor cadastrado com sucesso!"
      redirect_to listing_user_path
    else
      flash[:error] = "Atenção verifique os campos"
      redirect_to new_users_path
      puts @user.errors.full_messages
    end

  end

  # POST /users
  # POST /users.json
  def create_consultants #caputra os dados do novo consulto vinculado ao diretor
    #verificar quantos consultor tem cadastrado e bloquear caso cadastre mais
    result = ConsultantsServices.new.verfy_current_user_by_consultants(current_user.id)
    if result == 20 #verifica se o total de dependentes for 20
      redirect_to new_consultant_path
    else
      @user = User.new(user_params.merge(password: '123456', status: false, type_user_id: 3, dependent_id: current_user.id, situation: false))
      # if check_cpf(params[:user][:cpf])
        if @user.save
          flash[:success] = "Consultor cadastrado com sucesso!"
          redirect_to all_consultants_path
        else
          flash[:error] = "Atenção verifique os campos"
          redirect_to new_consultant_path
          puts @user.errors.full_messages
        end
      # else
      #   flash[:error] = "Cpf invalido"
      #   render :new
      # end
    end

  end

  # PATCH/PUT /users/1
  # PATCH/PUT /users/1.json
  def update
    respond_to do |format|
      if @user.update(user_params)
        format.html {redirect_to listing_user_path, notice: 'User was successfully updated.'}
        format.json {render :show, status: :ok, location: @user}
      else
        format.html {render :edit}
        format.json {render json: @user.errors, status: :unprocessable_entity}
      end
    end
  end

  def update_password
    @user = current_user
    if @user.update(user_params)
      flash[:success] = "Senha atualizada"
      redirect_to root_path
    else
      flash[:error] = "Não em possivel atualizar senha, erro interno"
      redirect_to get_password_path
    end
  end

  # DELETE /users/1
  # DELETE /users/1.json
  def destroy
    @user.destroy
    redirect_to listing_user_path
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_user
    @user = User.find(params[:id])
  end

  # Never trust parameters from the scary internet, only allow the white list through.
  def user_params
    params.require(:user).permit(:name, :email, :password, :confirmation_password, :phone, :cpf, :cep, :status, :day_payment, :street, :neighborhood, :city_id, :type_user_id, :type_payment_id)
  end
end
