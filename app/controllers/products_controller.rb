class ProductsController < ApplicationController
  before_action :set_product, only: %i[show edit update destroy]

  # GET /products
  # GET /products.json
  def index
    @products = Product.all
    @q = Product.ransack(params[:q])

    @products = @q.result(distinct: true)
    # @pagy, @products = pagy(@products)
  end

  def index_catalog
    @catalogs = Catalog.where(user_id: current_user.id).all
    # @pagy, @catalogs = pagy(@catalogs)
  end

  # GET /products/1
  # GET /products/1.json
  def show; end

  # GET /products/new
  def new
    @product = Product.new
  end

  # GET /products/1/edit
  def edit; end

  # POST /products
  # POST /products.json
  def create
    @product = Product.new(product_params.merge(user_id: current_user.id))
    respond_to do |format|
      if @product.save
        format.html { redirect_to products_url }
        format.json { render :show, status: :created, location: @product }
      else
        format.html { render :new }
        format.json { render json: @product.errors, status: :unprocessable_entity }
        puts '==='
        puts @product.errors.full_messages
      end
    end
  end

  def edit_product_catalog
    @catalog = Catalog.find(params[:id])
  end

  # PATCH/PUT /products/1
  # PATCH/PUT /products/1.json
  def update
    if @product.update(product_params)
      flash[:success] = 'Produto atualizado  com sucesso'
      redirect_to products_path
    else
      flash[:error] = 'Verifique os campos'
      render :edit
    end
  end

  def update_product_catalog
    @catalog = Catalog.find(params[:id])
    price = params[:catalog][:price].to_s
    if @catalog.update(price: price.gsub('R$', '').to_s.gsub(',', '.'))
      flash[:success] = 'Valor atualizado!'
      redirect_to index_catalog_path
    else
      flash[:success] = 'Erro ao atualizar o valor!'
      redirect_to edit_product_catalog_path(params[:id])
    end
  end

  def update_add_catalog # recebe id do produto
    product = Product.find(params[:id])
    @catalog = Catalog.new(user_id: current_user.id, name: product.name, price: product.price,
                           description: product.description, category_id: product.category_id, product_id: product.id)
    if @catalog.save
      flash[:success] = 'Produto adicionado ao catalogo!'
      redirect_to products_path
    else
      flash[:error] = 'Produto não adicionado ao catalogo!'
      redirect_to product_path
    end
  end

  # DELETE /products/1
  # DELETE /products/1.json
  def destroy
    @product.destroy
    respond_to do |format|
      format.html { redirect_to products_url }
      format.json { head :no_content }
    end
  end

  def catalog_destroy
    @catalog = Catalog.find(params[:id])
    @stock = Stock.where(catalog_id: @catalog.id).take
    if @stock.present?
      flash[:warning] = 'Item removido do estoque!'
      @stock.destroy
    end
    flash[:success] = 'Removido do catalogo'
    redirect_to index_catalog_path
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_product
    @product = Product.find(params[:id])
  end

  # Never trust parameters from the scary internet, only allow the white list through.
  def product_params
    params.require(:product).permit(:name, :price, :description, :category_id)
  end
end
