require "test_helper"

class SettingsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
  end

  test "requires authentication" do
    get settings_path

    assert_redirected_to new_session_path
  end

  test "shows settings for signed in user" do
    sign_in_as(@user)

    get settings_path

    assert_response :success
    assert_includes response.body, "Account / Settings"
    assert_includes response.body, "Sign out"
  end

  test "sign out clears session" do
    sign_in_as(@user)

    delete session_path

    assert_redirected_to new_session_path
    assert_empty cookies[:session_id]

    get settings_path

    assert_redirected_to new_session_path
  end
end
