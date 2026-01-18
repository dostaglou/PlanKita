class CalendarController < ApplicationController
  def month
    @date = resolve_date
    @prev_month = @date.prev_month
    @next_month = @date.next_month
    start_date = @date.beginning_of_month.beginning_of_week(:sunday)
    end_date = @date.end_of_month.end_of_week(:sunday)
    @days = (start_date..end_date).to_a

    range_start = start_date.beginning_of_day
    range_end = end_date.end_of_day
    events = Current.user.events.where(starts_at: range_start..range_end)
    @events_by_date = events.group_by { |event| event_local_date(event) }
  end

  def day
    @date = resolve_date
    @prev_day = @date - 1
    @next_day = @date + 1
    day_start = @date.beginning_of_day
    day_end = @date.end_of_day
    @new_event_start = Time.zone.local(@date.year, @date.month, @date.day, 9)

    @events = Current.user.events.where(starts_at: day_start..day_end).ordered
    @tasks_due = Current.user.tasks.incomplete.where(due_on: @date)
  end

  private
    def resolve_date
      Date.iso8601(params[:date])
    rescue ArgumentError, TypeError
      Time.zone.today
    end

    def event_local_date(event)
      zone = event.time_zone.presence || Time.zone.name
      event.starts_at.in_time_zone(zone).to_date
    end
end
