require "test_helper"

class EventsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
  end

  test "requires authentication" do
    get events_path

    assert_redirected_to new_session_path
  end

  test "creates, updates, shows, and deletes event" do
    sign_in_as(@user)

    starts_at = Time.zone.local(2026, 1, 15, 9)
    assert_difference("Event.count", 1) do
      post events_path, params: { event: { title: "Dentist", starts_at: starts_at, all_day: "0" } }
    end

    event = Event.order(:id).last
    assert_redirected_to event_path(event)

    get event_path(event)
    assert_response :success
    assert_includes response.body, "Dentist"

    patch event_path(event), params: { event: { title: "Dentist visit" } }
    assert_redirected_to event_path(event)
    assert_equal "Dentist visit", event.reload.title

    delete event_path(event)
    assert_redirected_to events_path
    assert_not Event.exists?(event.id)
  end

  test "prepopulates new event from params" do
    sign_in_as(@user)

    starts_at = Time.zone.local(2026, 1, 15, 9)
    get new_event_path(event: { title: "Grocery run", starts_at: starts_at })

    assert_response :success
    assert_includes response.body, "value=\"Grocery run\""
    assert_includes response.body, "value=\"2026-01-15T09:00\""
  end

  test "prevents cross-user access" do
    other_event = Event.create!(user: users(:two), title: "Other", starts_at: Time.zone.local(2026, 1, 20, 10))
    sign_in_as(@user)

    get event_path(other_event)
    assert_response :not_found

    patch event_path(other_event), params: { event: { title: "Nope" } }
    assert_response :not_found

    delete event_path(other_event)
    assert_response :not_found
  end
end
