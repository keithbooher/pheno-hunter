class CreateRubrics < ActiveRecord::Migration[7.0]
  def change
    create_table :rubrics do |t|
      t.string :name
      t.text :description
      t.boolean :is_default

      t.timestamps
    end
  end
end
