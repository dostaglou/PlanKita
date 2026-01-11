require "application_system_test_case"

class HomeNavigationTest < ApplicationSystemTestCase
  fixtures :users

  test "root page loads with sign in link" do
    visit root_path

    assert_text "Plan Kita"
    assert_link "Sign in", href: new_session_path
  end

  test "signed in nav shows sign out" do
    user = users(:one)

    visit new_session_path
    fill_in "email_address", with: user.email_address
    fill_in "password", with: "password"
    click_button "Sign in"

    assert_current_path root_path
    assert_button "Sign out"
    assert_text user.email_address
  end
end
