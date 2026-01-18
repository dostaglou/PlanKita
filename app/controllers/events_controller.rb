class EventsController < ApplicationController
  before_action :set_event, only: [ :show, :edit, :update, :destroy ]

  def index
    @events = Current.user.events.ordered
  end

  def show
  end

  def new
    @event = Current.user.events.new(prefill_params)
    @event.time_zone ||= Time.zone.name
  end

  def create
    @event = Current.user.events.new(event_params)
    @event.time_zone ||= Time.zone.name

    if @event.save
      redirect_to event_path(@event), notice: "Event created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @event.time_zone ||= Time.zone.name
  end

  def update
    if @event.update(event_params)
      redirect_to event_path(@event), notice: "Event updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event.destroy
    redirect_to events_path, notice: "Event removed."
  end

  private
    def set_event
      @event = Current.user.events.find(params[:id])
    end

    def event_params
      params.require(:event).permit(:title, :description, :location, :starts_at, :ends_at, :all_day, :time_zone)
    end

    def prefill_params
      params.fetch(:event, ActionController::Parameters.new)
        .permit(:title, :description, :location, :starts_at, :ends_at, :all_day, :time_zone)
    end
end
