class CreateTraitExpressions < ActiveRecord::Migration[7.0]
  def change
    create_table :trait_expressions do |t|
      t.references :genetic_profile, null: false, foreign_key: true
      t.references :trait, null: false, foreign_key: true
      t.string :observed_phenotype
      t.string :inferred_genotype
      t.string :confidence
      t.text :notes
      t.date :expressed_at

      t.timestamps
    end
  end
end
