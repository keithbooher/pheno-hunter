class CreatePlants < ActiveRecord::Migration[7.0]
  def change
    create_table :plants do |t|
      t.string :name
      t.string :plant_code
      t.string :sex
      t.string :observed_sex
      t.string :status
      t.integer :strain_id
      t.integer :seed_batch_id
      t.integer :mother_id
      t.integer :father_id
      t.boolean :is_keeper
      t.string :keeper_name
      t.date :born_on
      t.date :harvested_on
      t.text :notes
      t.string :tags

      t.timestamps
    end
  end
end
