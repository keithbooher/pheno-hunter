class CreateGrows < ActiveRecord::Migration[7.0]
  def change
    create_table :grows do |t|
      t.string :name
      t.string :status
      t.string :medium
      t.string :space
      t.string :light_type
      t.date :start_date
      t.date :end_date
      t.string :stage
      t.text :notes

      t.timestamps
    end
  end
end
