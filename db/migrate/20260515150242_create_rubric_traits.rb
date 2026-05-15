class CreateRubricTraits < ActiveRecord::Migration[7.0]
  def change
    create_table :rubric_traits do |t|
      t.references :rubric, null: false, foreign_key: true
      t.string :trait_name
      t.decimal :weight
      t.text :description
      t.string :stage

      t.timestamps
    end
  end
end
