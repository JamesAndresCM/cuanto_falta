class PeriodicSyncJob < ApplicationJob
  queue_as :default

  def perform
    BusStop.find_each do |bus_stop|
      SyncBusStopJob.perform_later(bus_stop.code)
    end
  end
end
