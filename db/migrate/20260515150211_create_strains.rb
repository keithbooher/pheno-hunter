class CreateStrains < ActiveRecord::Migration[7.0]
  def change
    create_table :strains do |t|
      t.string :name
      t.string :breeder
      t.string :generation
      t.string :chemotype
      t.text :notes
      t.boolean :autoflower
      t.boolean :feminized
      t.string :tags

      t.timestamps
    end
  end
end
