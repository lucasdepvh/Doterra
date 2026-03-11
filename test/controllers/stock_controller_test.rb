require 'test_helper'

class StockControllerTest < ActionDispatch::IntegrationTest
  test "should get stock" do
    get stock_stock_url
    assert_response :success
  end

end
