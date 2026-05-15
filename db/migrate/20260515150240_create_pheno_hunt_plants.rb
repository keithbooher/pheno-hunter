class CreatePhenoHuntPlants < ActiveRecord::Migration[7.0]
  def change
    create_table :pheno_hunt_plants do |t|
      t.references :pheno_hunt, null: false, foreign_key: true
      t.references :plant, null: false, foreign_key: true
      t.string :status
      t.text :cull_reason

      t.timestamps
    end
  end
end
