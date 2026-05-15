class CreateGeneticProfiles < ActiveRecord::Migration[7.0]
  def change
    create_table :genetic_profiles do |t|
      t.references :plant, null: false, foreign_key: true
      t.text :notes
      t.decimal :stability_score

      t.timestamps
    end
  end
end
