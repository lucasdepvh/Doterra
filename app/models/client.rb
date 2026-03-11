class Client < ApplicationRecord
  belongs_to :city
  has_many :user

  validates :name, :city, presence: true


  def name=(value)
    write_attribute(:name, value.to_s.upcase)
  end

end
