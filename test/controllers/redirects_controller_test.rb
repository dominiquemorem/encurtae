require "test_helper"

class RedirectsControllerTest < ActionDispatch::IntegrationTest
  test "should get redirect" do
    get redirects_redirect_url
    assert_response :success
  end
end
