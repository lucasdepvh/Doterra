class StockServices


  def verify_exist_must(product_id)
    product = Stock.where(catalog_id: product_id)
    if product.present?
      return true
    else
      return false
    end
  end

  def verify_exist_quantities_for_requests(product_id)
    product = Stock.where(catalog_id: product_id).take
    if product == nil
      return false
    else
      if product.quantities.present? || product.quantities == 0
        return true
      else
        return false
      end
    end
  end

  def remove_quantitie_catalog(product, quantities)
 
    product = Stock.where(catalog_id: product).take
    new_quantities = product.quantities.to_i - quantities.to_i
    if new_quantities < 0
      return true
    else
      Stock.where(id: product.id).update(quantities: new_quantities)
      return false
    end
  end

  def add_quantitie_catalog(product, quantities)
    product = Stock.where(catalog_id: product).take
    new_quantities = product.quantities.to_i + quantities.to_i
    if new_quantities < 0
      return true
    else
      Stock.where(id: product.id).update(quantities: new_quantities)
      return false
    end
  end
end
