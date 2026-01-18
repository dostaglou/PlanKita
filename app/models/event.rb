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
class Event < ApplicationRecord
  belongs_to :user

  validates :title, presence: true
  validates :starts_at, presence: true
  validate :ends_at_after_starts_at
  validate :time_zone_valid

  scope :ordered, -> { order(Arel.sql("all_day DESC"), :starts_at) }

  private
    def ends_at_after_starts_at
      return if ends_at.blank? || starts_at.blank?

      errors.add(:ends_at, "must be after starts at") if ends_at <= starts_at
    end

    def time_zone_valid
      return if time_zone.blank?

      errors.add(:time_zone, "must be a valid time zone") unless ActiveSupport::TimeZone[time_zone]
    end
end
