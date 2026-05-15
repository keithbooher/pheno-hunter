class CreateGrowPlants < ActiveRecord::Migration[7.0]
  def change
    create_table :grow_plants do |t|
      t.references :grow, null: false, foreign_key: true
      t.references :plant, null: false, foreign_key: true
      t.string :position
      t.text :notes

      t.timestamps
    end
  end
end
