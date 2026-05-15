class CreateEnvironmentLogs < ActiveRecord::Migration[7.0]
  def change
    create_table :environment_logs do |t|
      t.references :grow, null: false, foreign_key: true
      t.datetime :logged_at
      t.string :stage
      t.decimal :ppfd
      t.decimal :dli
      t.string :photoperiod
      t.decimal :temp_day
      t.decimal :temp_night
      t.decimal :rh_day
      t.decimal :rh_night
      t.integer :co2_ppm
      t.decimal :vpd
      t.decimal :ph_water
      t.decimal :ec_water
      t.text :notes

      t.timestamps
    end
  end
end
