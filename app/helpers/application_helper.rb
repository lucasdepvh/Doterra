module ApplicationHelper
  require 'date'
  # include Pagy::Frontend

  def flash_message
    notification = ''
    %i[success info warning error].each do |type|
      next unless flash[type]

      notification += "<script>
      alertify.set('notifier','position', 'top-center');
      alertify.#{type}('#{flash[type]}', 'top-center');
             </script>"
    end
    notification.html_safe
  end

  def clients_all_for_user
    Client.where(user_id: current_user.id).count if user_signed_in?
  end

  def products_all_for_user
    Product.all.count if user_signed_in?
  end

  def requests_all_for_user
    Request.where(user_id: current_user.id).count if user_signed_in?
  end

  def consultants_all_for_user
    Consultant.where(user_id: current_user.id).count if user_signed_in?
  end

  def number_to_currency_br(number)
    number_to_currency(number, unit: 'R$ ', separator: ',', delimiter: '.')
  end

  def javascript(javascript)
    content_for(:javascript) { javascript_include_tag javascript }
  end

  def next_day_payment(day_payment_user)
    date = DateTime.now
    if day_payment_user.present?
      "#{day_payment_user}/#{date.mon + 1}/#{date.year}"
    else
      ' Indefinida '
    end
  end

  def product_exist_on_catalog(product_id)
    product = Catalog.where(product_id: product_id).take
    if product.present?
      true
    else
      false
    end
  end
end
