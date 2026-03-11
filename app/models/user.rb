class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
  :recoverable, :rememberable, :validatable
  belongs_to :city
  belongs_to :type_user
  has_many :client
  has_many :requests
  # belongs_to :type_payment, optional: :true

  def to_s
    name
  end
  def name=(value)
    write_attribute(:name, value.to_s.upcase)
  end
end
