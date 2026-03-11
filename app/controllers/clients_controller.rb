class ClientsController < ApplicationController
  before_action :set_client, only: [:show, :edit, :update, :destroy]

  # GET /clients
  # GET /clients.json
  def index
    @q = Client.search(params[:q])
    @clients = Client.where(user_id: current_user).all
    @pagy, @clients = pagy(@clients)
  end

  # GET /clients/1
  # GET /clients/1.json
  def show
  end

  # GET /clients/new
  def new

    @client = Client.new
  end

  # GET /clients/1/edit
  def edit
  end

  # POST /clients
  # POST /clients.json
  def create
    @client = Client.new(client_params.merge(user_id: current_user.id))
    if params[:client][:name].present?
      if params[:client][:phone].present?
          if @client.save
            flash[:success] = "Cadastro realizado  com sucesso"
            redirect_to clients_path
          else
            flash[:error] = "Verifique os campos"
            redirect_to new_client_path
          end

        else
          flash[:error] = "Telefone Obrigatorio"
          redirect_to new_client_path
        end

      else
        flash[:error] = "Nome obrigatorio"
        redirect_to new_client_path
      end
  end

  # PATCH/PUT /clients/1
  # PATCH/PUT /clients/1.json
  def update
      if @client.update(client_params)
          flash[:success] = "Cadastro atualizado  com sucesso"
          redirect_to clients_path
      else
        flash[:error] = "Verifique os campos"
        render :edit
      end
    end

  # DELETE /clients/1
  # DELETE /clients/1.json
  def destroy
    begin
      @client.destroy
      redirect_to clients_url, notice: 'Excluído com sucesso'
    rescue StandardError
      redirect_to clients_url, alert: 'Não excluído, pois está relacionado a uma outra tabela'
    end
  end


  private

  # Use callbacks to share common setup or constraints between actions.
  def set_client
    @client = Client.find(params[:id])
  end

  # Never trust parameters from the scary internet, only allow the white list through.
  def client_params
    params.require(:client).permit(:name, :phone, :cpf ,:cep, :birth,:street, :email, :cpf, :city_id, :user_id, :neighborhood, :complemento)
  end
end
