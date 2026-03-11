class Request < ApplicationRecord
  belongs_to :catalog
  belongs_to :client
  belongs_to :user
  belongs_to :category

  validates :amount, presence: true
end
