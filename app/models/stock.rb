class Stock < ApplicationRecord
  belongs_to :catalog

  def to_i
    quantities
  end
end
