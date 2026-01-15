class TransitApiService
  include HTTParty

  base_uri "https://api.xor.cl/red"

  class << self
    def get_bus_stop(code)
      cache_key = "bus_stop_#{code}"

      cached_data = Rails.cache.read(cache_key)
      return cached_data if cached_data && !cache_expired?(cached_data)

      response = get("/bus-stop/#{code}")
      return nil unless response.success?

      data = response.parsed_response
      Rails.cache.write(cache_key, data, expires_in: 5.minutes)

      data
    end

    def sync_bus_stop_to_db(code)
      api_data = get_bus_stop(code)
      return nil unless api_data

      bus_stop = BusStop.find_or_initialize_by(code: code)
      bus_stop.update!(
        name: api_data["name"],
        last_sync: Time.current
      )

      sync_services(bus_stop, api_data["services"])
      bus_stop
    end

    private

    def sync_services(bus_stop, services_data)
      services_data.each do |service_data|
        service = bus_stop.services.find_or_initialize_by(service_id: service_data["id"])
        service.update!(
          valid: service_data["valid"],
          buses_data: service_data["buses"],
          last_updated: Time.current
        )
      end

      bus_stop.services.where.not(service_id: services_data.map { |s| s["id"] }).destroy_all
    end

    def cache_expired?(data)
      return true unless data["cached_at"]

      Time.current - Time.parse(data["cached_at"]) > 5.minutes
    end
  end
end
