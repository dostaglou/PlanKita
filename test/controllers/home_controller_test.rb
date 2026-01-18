require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "signed in hub links" do
    sign_in_as(users(:one))

    get root_path

    assert_response :success
    assert_includes response.body, "href=\"#{tasks_path}\""
    assert_includes response.body, "href=\"#{calendar_path}\""
    assert_includes response.body, "href=\"#{events_path}\""
    assert_includes response.body, "href=\"#{dashboard_path}\""
    assert_includes response.body, "href=\"#{settings_path}\""
  end
end
