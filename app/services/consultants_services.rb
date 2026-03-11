class ConsultantsServices

  def verfy_current_user_by_consultants(id_usuer)
    array = []
    listing_users_by_directory = User.where(dependent_id: id_usuer).all
    listing_users_by_directory.each do |listing|
      array.push(listing.id)
    end
    return array.count
  end

end