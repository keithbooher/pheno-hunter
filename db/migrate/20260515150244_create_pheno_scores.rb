class CreatePhenoScores < ActiveRecord::Migration[7.0]
  def change
    create_table :pheno_scores do |t|
      t.references :pheno_hunt_plant, null: false, foreign_key: true
      t.references :rubric, null: false, foreign_key: true
      t.string :stage
      t.date :scored_at
      t.text :notes

      t.timestamps
    end
  end
end
