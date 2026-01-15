class BusStop < ApplicationRecord
  has_many :services, dependent: :destroy

  validates :code, presence: true, uniqueness: true

  def self.sync_from_api(code)
    response = HTTParty.get("https://api.xor.cl/red/bus-stop/#{code}")
    return nil unless response.success?

    data = response.parsed_response
    bus_stop = find_or_initialize_by(code: code)
    bus_stop.update!(
      name: data["name"],
      last_sync: Time.current
    )

    bus_stop.sync_services(data["services"])
    bus_stop
  end

  def sync_services(services_data)
    services_data.each do |service_data|
      service = services.find_or_initialize_by(service_id: service_data["id"])
      service.update!(
        valid: service_data["valid"],
        buses_data: service_data["buses"],
        last_updated: Time.current
      )
    end

    services.where.not(service_id: services_data.map { |s| s["id"] }).destroy_all
  end
end
