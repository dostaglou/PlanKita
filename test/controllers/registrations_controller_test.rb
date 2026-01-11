require "test_helper"

class RegistrationsControllerTest < ActionDispatch::IntegrationTest
  test "create with valid details signs in user" do
    assert_difference("User.count", 1) do
      post sign_up_path, params: {
        user: {
          username: "new_user",
          email_address: "new_user@example.com",
          password: "password",
          password_confirmation: "password"
        }
      }
    end

    assert_redirected_to dashboard_path
    assert cookies[:session_id]

    follow_redirect!
    assert_response :success
    assert_includes response.body, "Sign out"
  end

  test "create with invalid details does not create user" do
    assert_no_difference("User.count") do
      post sign_up_path, params: {
        user: {
          username: "",
          email_address: "",
          password: "",
          password_confirmation: ""
        }
      }
    end

    assert_response :unprocessable_entity
    assert_select "li", text: "Username can't be blank"
  end

  test "allows duplicate usernames" do
    existing = users(:one)

    assert_difference("User.count", 1) do
      post sign_up_path, params: {
        user: {
          username: existing.username,
          email_address: "new_user@example.com",
          password: "password",
          password_confirmation: "password"
        }
      }
    end

    assert_redirected_to dashboard_path
    assert cookies[:session_id]
  end
end
