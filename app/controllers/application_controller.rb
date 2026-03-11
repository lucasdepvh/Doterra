class ApplicationController < ActionController::Base
  before_action :authenticate_user!, :verify_type_user, :automatic_verifi_user_payment
  include Pagy::Backend

  def verify_type_user
    if user_signed_in? && (current_user.type_user_id == [1..3])
      Devise.sign_out_all_scopes ? sign_out : sign_out(resource_name)
      redirect_to root_path
    end
  end

  def automatic_verifi_user_payment
    @users = User.where(type_user_id: [2, 3], situation: true).all
    @users.each do |user_id|
      array_user_day = user_id.day_payment
      array_user_id = user_id.id
      puts array_user_id
      UsersServices.new.payment_user_into_current_mon(array_user_id, array_user_day)
    end
  end
end
