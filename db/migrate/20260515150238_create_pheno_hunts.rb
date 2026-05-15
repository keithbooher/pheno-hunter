class CreatePhenoHunts < ActiveRecord::Migration[7.0]
  def change
    create_table :pheno_hunts do |t|
      t.string :name
      t.references :grow, null: false, foreign_key: true
      t.string :status
      t.text :notes
      t.date :started_at
      t.date :completed_at

      t.timestamps
    end
  end
end
