class StockController < ApplicationController

  def stock
    if StockServices.new.verify_exist_must(params[:product_id])
      get_current_quantitite = Stock.where(catalog_id: params[:product_id]).take
      new_quantitie = get_current_quantitite.quantities.to_i + params[:quantities].to_i
      @stocknew_update = Stock.where(catalog_id: params[:product_id])
      if @stocknew_update.update(quantities: new_quantitie)
        flash[:success] = "Quantidade inserida ao estoque!"
      else
        flash[:error] = "Quantidade não inserida ao estoque!"
      end
    else
      @stocknew = Stock.new(catalog_id: params[:product_id], quantities: params[:quantities])
      if @stocknew.save
        flash[:success] = "Quantidade inserida ao estoque!"
      else
        flash[:error] = "Quantidade não inserida ao estoque!"
      end
    end
  end
end
