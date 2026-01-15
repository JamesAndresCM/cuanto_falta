class CreateBusStops < ActiveRecord::Migration[7.1]
  def change
    create_table :bus_stops do |t|
      t.string :code, null: false
      t.string :name
      t.float :latitude
      t.float :longitude
      t.datetime :last_sync

      t.timestamps
    end

    add_index :bus_stops, :code, unique: true
  end
end
