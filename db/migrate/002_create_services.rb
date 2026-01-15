class CreateServices < ActiveRecord::Migration[7.1]
  def change
    create_table :services do |t|
      t.references :bus_stop, null: false, foreign_key: true
      t.string :service_id, null: false
      t.boolean :valid, default: true
      t.json :buses_data
      t.datetime :last_updated

      t.timestamps
    end

    add_index :services, %i[bus_stop_id service_id], unique: true
  end
end
