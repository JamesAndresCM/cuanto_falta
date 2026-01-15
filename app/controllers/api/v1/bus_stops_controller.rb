class Api::V1::BusStopsController < ApplicationController
  before_action :set_bus_stop, only: %i[show services sync]

  def index
    @bus_stops = BusStop.all
    render json: @bus_stops
  end

  def show
    render json: @bus_stop, include: :services
  end

  def services
    render json: @bus_stop.services
  end

  def sync
    result = TransitApiService.sync_bus_stop_to_db(@bus_stop.code)

    if result
      render json: {
        message: "Bus stop synced successfully",
        bus_stop: result,
        services: result.services
      }
    else
      render json: { error: "Failed to sync bus stop" }, status: :unprocessable_entity
    end
  end

  private

  def set_bus_stop
    @bus_stop = BusStop.find_by(code: params[:id])
    render json: { error: "Bus stop not found" }, status: :not_found unless @bus_stop
  end
end
