class CreateFeedEvents < ActiveRecord::Migration[7.0]
  def change
    create_table :feed_events do |t|
      t.references :grow, null: false, foreign_key: true
      t.datetime :logged_at
      t.string :stage
      t.string :feed_type
      t.decimal :water_volume_l
      t.decimal :ph_in
      t.decimal :ph_out
      t.decimal :ec_in
      t.decimal :ec_out
      t.decimal :runoff_volume_l
      t.text :notes
      t.jsonb :plant_ids

      t.timestamps
    end
  end
end
