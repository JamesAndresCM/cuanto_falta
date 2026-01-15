class Service < ApplicationRecord
  belongs_to :bus_stop

  validates :service_id, presence: true

  def buses
    return [] unless buses_data

    buses_data.map do |bus_data|
      Bus.new(
        id: bus_data["id"],
        meters_distance: bus_data["meters_distance"],
        min_arrival_time: bus_data["min_arrival_time"],
        max_arrival_time: bus_data["max_arrival_time"]
      )
    end
  end

  class Bus
    attr_reader :id, :meters_distance, :min_arrival_time, :max_arrival_time

    def initialize(id:, meters_distance:, min_arrival_time:, max_arrival_time:)
      @id = id
      @meters_distance = meters_distance
      @min_arrival_time = min_arrival_time
      @max_arrival_time = max_arrival_time
    end
  end
end
