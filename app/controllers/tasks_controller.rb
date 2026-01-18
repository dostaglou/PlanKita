class TasksController < ApplicationController
  before_action :set_task, only: [ :edit, :update, :destroy ]

  def index
    @task = build_task
    @show_completed = params[:show_completed].present?
    load_tasks
  end

  def create
    @task = Current.user.tasks.new(task_params)
    @show_completed = params[:show_completed].present?

    if @task.save
      respond_to do |format|
        format.html { redirect_to tasks_path(show_completed: (@show_completed ? "1" : nil)), notice: "Task added." }
        format.turbo_stream do
          render turbo_stream: [
            turbo_stream.prepend("tasks", partial: "tasks/task", locals: { task: @task, show_completed: @show_completed }),
            turbo_stream.remove("tasks_empty_state"),
            turbo_stream.replace("quick_task_form", partial: "tasks/form", locals: { task: build_task, show_completed: @show_completed })
          ]
        end
      end
    else
      load_tasks
      respond_to do |format|
        format.html { render :index, status: :unprocessable_entity }
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "quick_task_form",
            partial: "tasks/form",
            locals: { task: @task, show_completed: @show_completed }
          ), status: :unprocessable_entity
        end
      end
    end
  end

  def edit
    @show_completed = params[:show_completed].present?
  end

  def update
    @show_completed = params[:show_completed].present?
    was_completed = @task.completed_at?
    saved = update_task

    respond_to do |format|
      if saved
        format.html { redirect_to tasks_path(show_completed: (@show_completed ? "1" : nil)), notice: "Task updated." }
        format.turbo_stream { render turbo_stream: turbo_stream_updates(was_completed) }
      else
        format.html { redirect_to tasks_path(show_completed: (@show_completed ? "1" : nil)), alert: "Unable to update task." }
        format.turbo_stream { head :unprocessable_entity }
      end
    end
  end

  def destroy
    @show_completed = params[:show_completed].present?
    @task.destroy

    respond_to do |format|
      format.html { redirect_to tasks_path(show_completed: (@show_completed ? "1" : nil)), notice: "Task removed." }
      format.turbo_stream { render turbo_stream: turbo_stream.remove(@task) }
    end
  end

  private
    def set_task
      @task = Current.user.tasks.find(params[:id])
    end

    def task_params
      params.require(:task).permit(:title, :notes, :due_on)
    end

    def build_task
      Current.user.tasks.new(due_on: Time.zone.tomorrow)
    end

    def load_tasks
      tasks = Current.user.tasks.ordered
      @incomplete_tasks = tasks.incomplete
      @completed_tasks = @show_completed ? tasks.complete : Task.none
    end

    def update_task
      if params[:toggle_completed].present?
        @task.completed_at = @task.completed_at? ? nil : Time.current
        @task.save
      else
        @task.update(task_params)
      end
    end

    def turbo_stream_updates(was_completed)
      now_completed = @task.completed_at?

      if @show_completed
        return turbo_stream.replace(@task, partial: "tasks/task", locals: { task: @task, show_completed: @show_completed }) if was_completed == now_completed

        return [
          turbo_stream.remove(@task),
          turbo_stream.prepend("completed_tasks", partial: "tasks/task", locals: { task: @task, show_completed: @show_completed }),
          turbo_stream.remove("completed_tasks_empty_state")
        ] if now_completed

        return [
          turbo_stream.remove(@task),
          turbo_stream.prepend("tasks", partial: "tasks/task", locals: { task: @task, show_completed: @show_completed }),
          turbo_stream.remove("tasks_empty_state")
        ]
      end

      return turbo_stream.remove(@task) if now_completed

      return [
        turbo_stream.prepend("tasks", partial: "tasks/task", locals: { task: @task, show_completed: @show_completed }),
        turbo_stream.remove("tasks_empty_state")
      ] if was_completed && !now_completed

      turbo_stream.replace(@task, partial: "tasks/task", locals: { task: @task, show_completed: @show_completed })
    end
end
