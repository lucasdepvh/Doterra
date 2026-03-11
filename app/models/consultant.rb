class Consultant < ApplicationRecord
  belongs_to :city
  has_many :user

  # validates :cpf_attr, :cpf => true


  def name=(value)
    write_attribute(:name, value.to_s.upcase)
  end

end
