class SyncBusStopJob < ApplicationJob
  queue_as :default

  def perform(bus_stop_code)
    result = TransitApiService.sync_bus_stop_to_db(bus_stop_code)

    if result
      Rails.logger.info "Successfully synced bus stop #{bus_stop_code}"
    else
      Rails.logger.error "Failed to sync bus stop #{bus_stop_code}"
    end
  end
end
