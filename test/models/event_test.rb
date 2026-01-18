# == Schema Information
#
# Table name: events
#
#  id          :integer          not null, primary key
#  all_day     :boolean          default(FALSE), not null
#  description :text
#  ends_at     :datetime
#  location    :string
#  starts_at   :datetime         not null
#  time_zone   :string
#  title       :string           not null
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#  user_id     :integer          not null
#
# Indexes
#
#  index_events_on_user_id                (user_id)
#  index_events_on_user_id_and_starts_at  (user_id,starts_at)
#
# Foreign Keys
#
#  user_id  (user_id => users.id)
#
require "test_helper"

class EventTest < ActiveSupport::TestCase
  test "requires title and starts_at" do
    event = Event.new(user: users(:one), title: "", starts_at: nil)

    assert_not event.valid?
    assert_includes event.errors[:title], "can't be blank"
    assert_includes event.errors[:starts_at], "can't be blank"
  end

  test "requires ends_at after starts_at" do
    starts_at = Time.zone.local(2026, 1, 15, 9)
    event = Event.new(user: users(:one), title: "Checkup", starts_at: starts_at, ends_at: starts_at)

    assert_not event.valid?
    assert_includes event.errors[:ends_at], "must be after starts at"
  end

  test "validates time zone when provided" do
    event = Event.new(user: users(:one), title: "Call", starts_at: Time.zone.local(2026, 1, 15, 9), time_zone: "Mars/Phobos")

    assert_not event.valid?
    assert_includes event.errors[:time_zone], "must be a valid time zone"
  end
end
