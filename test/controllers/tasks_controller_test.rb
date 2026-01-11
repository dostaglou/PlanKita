require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
  end

  test "requires authentication" do
    get tasks_path

    assert_redirected_to new_session_path
  end

  test "creates task for signed in user" do
    sign_in_as(@user)

    assert_difference("Task.count", 1) do
      post tasks_path, params: { task: { title: "Apples" } }
    end

    task = Task.order(:id).last
    assert_equal @user.id, task.user_id
    assert_equal "Apples", task.title
    assert_redirected_to tasks_path
  end

  test "does not create task with blank title" do
    sign_in_as(@user)

    assert_no_difference("Task.count") do
      post tasks_path, params: { task: { title: "" } }
    end

    assert_response :unprocessable_entity
  end

  test "toggles task completion" do
    sign_in_as(@user)
    task = Task.create!(user: @user, title: "Finish report")

    patch task_path(task), params: { toggle_completed: true }

    assert task.reload.completed_at?

    patch task_path(task), params: { toggle_completed: true, show_completed: "1" }

    assert_nil task.reload.completed_at
  end

  test "prevents cross-user updates and deletes" do
    other_user = users(:two)
    task = Task.create!(user: other_user, title: "Other task")
    sign_in_as(@user)

    patch task_path(task), params: { toggle_completed: true }
    assert_response :not_found

    delete task_path(task)
    assert_response :not_found
  end
end
