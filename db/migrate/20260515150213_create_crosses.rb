class CreateCrosses < ActiveRecord::Migration[7.0]
  def change
    create_table :crosses do |t|
      t.string :name
      t.date :cross_date
      t.string :generation
      t.integer :mother_strain_id
      t.integer :father_strain_id
      t.string :intent_tags
      t.text :notes
      t.integer :seed_count
      t.string :status

      t.timestamps
    end
  end
end
