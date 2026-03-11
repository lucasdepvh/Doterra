class State < ApplicationRecord
  has_many :city
  def to_s
    description
  end
end
