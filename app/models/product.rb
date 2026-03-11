class Product < ApplicationRecord
  has_many :requests
  belongs_to :category
  belongs_to :user, optional: true

  def price=(price)
    if price.is_a?(String)
      price.gsub!(/[^0-9]/, "").insert(-3, '.').to_f
    end
    self[:price] = price
  end

  def to_s
    name
  end
end

