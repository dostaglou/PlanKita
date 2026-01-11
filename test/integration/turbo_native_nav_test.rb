require "test_helper"

class TurboNativeNavTest < ActionDispatch::IntegrationTest
  test "renders nav for normal requests" do
    get root_path

    assert_response :success
    assert_includes response.body, "Sign up"
  end

  test "does not render nav for turbo native requests" do
    get root_path, headers: { "X-Turbo-Native" => "1" }

    assert_response :success
    refute_includes response.body, "Sign up"
  end
end
