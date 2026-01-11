# == Schema Information
#
# Table name: tasks
#
#  id           :integer          not null, primary key
#  completed_at :datetime
#  due_on       :date
#  notes        :text
#  title        :string           not null
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#  user_id      :integer          not null
#
# Indexes
#
#  index_tasks_on_user_id                   (user_id)
#  index_tasks_on_user_id_and_completed_at  (user_id,completed_at)
#  index_tasks_on_user_id_and_due_on        (user_id,due_on)
#
# Foreign Keys
#
#  user_id  (user_id => users.id)
#
class Task < ApplicationRecord
  belongs_to :user

  validates :title, presence: true

  scope :incomplete, -> { where(completed_at: nil) }
  scope :complete, -> { where.not(completed_at: nil) }
  scope :due_today, -> { where(due_on: Time.zone.today) }
  scope :ordered, -> { order(Arel.sql("completed_at IS NOT NULL"), Arel.sql("due_on IS NULL"), :due_on, created_at: :desc) }
end
