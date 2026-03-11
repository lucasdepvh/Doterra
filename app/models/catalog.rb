class Catalog < ApplicationRecord
  belongs_to :category
  belongs_to :product
  belongs_to :user

end
