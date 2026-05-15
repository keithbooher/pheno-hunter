class CreateSeedBatches < ActiveRecord::Migration[7.0]
  def change
    create_table :seed_batches do |t|
      t.references :cross, null: false, foreign_key: true
      t.string :batch_code
      t.integer :seed_count
      t.date :germination_date
      t.text :notes

      t.timestamps
    end
  end
end
