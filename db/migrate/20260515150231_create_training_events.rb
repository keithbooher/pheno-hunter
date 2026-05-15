class CreateTrainingEvents < ActiveRecord::Migration[7.0]
  def change
    create_table :training_events do |t|
      t.references :grow, null: false, foreign_key: true
      t.references :plant, null: false, foreign_key: true
      t.datetime :logged_at
      t.string :technique
      t.text :notes

      t.timestamps
    end
  end
end
