class CreatePhenoScoreValues < ActiveRecord::Migration[7.0]
  def change
    create_table :pheno_score_values do |t|
      t.references :pheno_score, null: false, foreign_key: true
      t.references :rubric_trait, null: false, foreign_key: true
      t.integer :score
      t.text :notes

      t.timestamps
    end
  end
end
