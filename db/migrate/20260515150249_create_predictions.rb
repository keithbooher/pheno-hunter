class CreatePredictions < ActiveRecord::Migration[7.0]
  def change
    create_table :predictions do |t|
      t.string :name
      t.integer :plant_a_id
      t.integer :plant_b_id
      t.integer :cross_id
      t.jsonb :trait_ids
      t.jsonb :result
      t.text :notes

      t.timestamps
    end
  end
end
