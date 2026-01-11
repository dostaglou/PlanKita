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
require "test_helper"

class TaskTest < ActiveSupport::TestCase
  test "requires title" do
    task = Task.new(user: users(:one), title: "")

    assert_not task.valid?
    assert_includes task.errors[:title], "can't be blank"
  end
end
