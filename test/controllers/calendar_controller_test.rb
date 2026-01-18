require "test_helper"

class CalendarControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
  end

  test "requires authentication" do
    get calendar_path
    assert_redirected_to new_session_path

    get calendar_day_path(date: "2026-01-15")
    assert_redirected_to new_session_path
  end

  test "month view shows events" do
    sign_in_as(@user)
    Event.create!(user: @user, title: "Dentist", starts_at: Time.zone.local(2026, 1, 15, 9))

    get calendar_path(date: "2026-01-01")

    assert_response :success
    assert_includes response.body, "Dentist"
  end

  test "day view shows events and tasks due" do
    sign_in_as(@user)
    date = Date.new(2026, 1, 15)
    Event.create!(user: @user, title: "Dentist", starts_at: Time.zone.local(2026, 1, 15, 9))
    Task.create!(user: @user, title: "Apples", due_on: date)

    get calendar_day_path(date: date.to_s)

    assert_response :success
    assert_includes response.body, "Dentist"
    assert_includes response.body, "Apples"
  end
end
