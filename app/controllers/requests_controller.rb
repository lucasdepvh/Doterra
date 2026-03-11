class RequestsController < ApplicationController
  before_action :set_request, only: %i[show edit update destroy]

  # GET /requests
  # GET /requests.json
  def index
    if current_user.type_user_id == 1
      redirect_to listing_user_path
      elset
      redirect_to new_request_path
    end
  end

  def filter
    @request = Request.new
  end

  def billed
    @q = Request.where(user_id: current_user.id, billed: true).all.ransack(params[:q])
    @requests = @q.result(distinct: true)
    @total = []
    @requests.each do |request|
      @total.push(request.catalog.price * request.amount)
    end
    # @pagy, @requests = pagy(@requests)
  end

  def listing_by_clients
    if current_user.type_user_id == 2 || current_user.type_user_id == 3
      @client = Client.where(id: params[:id]).take
      @requests = Request.where(user_id: current_user.id, client_id: params[:id]).all
      # @pagy, @requests = pagy(@requests)
    else
      redirect_to listing_user_path
    end
  end

  # GET /requests/1
  # GET /requests/1.json
  def show
    if current_user.type_users_id == 2
      @requests = Request.where(user_id: current_user.id).all
    else
      redirect_to listing_user_path
    end
  end

  def billed_request # pagar pedido
    Request.where(id: params[:id]).update(billed: true, date_billed: Time.now)
    flash[:success] = 'Pagamento Efetuado'
    redirect_to new_request_path
  end

  # GET /requests/new
  def new
    if current_user.type_user_id == 1
      redirect_to listing_user_path
    else
      @request = Request.new
      @q = Request.where(user_id: current_user.id, billed: false).all.ransack(params[:q])
      @requests = @q.result(distinct: true)
      @total = []
      @requests.each do |request|
        @total.push(request.catalog.price * request.amount)
      end
      # @pagy, @requests = pagy(@requests)
    end
  end

  # GET /requests/1/edit
  def edit
    if current_user.type_user_id == 2
      @requests = Request.where(user_id: current_user.id).all
      # @pagy, @requests = pagy(@requests)
    else

      redirect_to listing_by_clients(current_user.id)
    end
  end

  # POST /requests
  # POST /requests.json
  def create
    if StockServices.new.verify_exist_quantities_for_requests(params[:request][:product_id])
      status = params[:status]
      if StockServices.new.remove_quantitie_catalog(params[:request][:product_id], params[:request][:amount])
        flash[:error] = 'Erro produto com estoque baixo!'
        redirect_to new_request_path
      else
        @request = Request.new(request_params.merge(status: status == 'on' ? 1 : 0, user_id: current_user.id,
                                                    billed: false, catalog_id: params[:request][:product_id]))
        if @request.save
          flash[:success] = 'Pedido Efetuado com Sucesso'
          redirect_to new_request_path
        else
          flash[:error] = 'Campos Obrigatorios '
          redirect_to new_request_path
        end
      end

    else
      flash[:error] = 'Produto sem estoque!'
    end
  end

  # PATCH/PUT /requests/1
  # PATCH/PUT /requests/1.json
  def update
    if @request.update(request_params.merge(status: params[:request][:status] == 'on' ? 1 : 0,
                                            user_id: current_user.id))
      flash[:success] = 'Pedido Atualizado com Sucesso'
      redirect_to new_request_path
    else
      redirect_to edit_request_path
    end
  end

  # DELETE /requests/1
  # DELETE /requests/1.json
  def destroy
    @request.destroy
    StockServices.new.add_quantitie_catalog(@request.catalog_id, @request.amount)
    flash[:success] = 'Pedido deletado com Sucesso'
    redirect_to new_request_path
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_request
    @request = Request.find(params[:id])
  end

  # Never trust parameters from the scary internet, only allow the white list through.
  def request_params
    params.require(:request).permit(:catalog_id, :client_id, :user_id, :category_id, :description, :status, :billed,
                                    :amount, :time, :date_billed)
  end
end
