class CreateTraits < ActiveRecord::Migration[7.0]
  def change
    create_table :traits do |t|
      t.string :name
      t.string :category
      t.string :inheritance_type
      t.text :description
      t.string :allele_notation
      t.jsonb :phenotype_map

      t.timestamps
    end
  end
end
