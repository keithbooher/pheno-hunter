class CreateFeedProducts < ActiveRecord::Migration[7.0]
  def change
    create_table :feed_products do |t|
      t.references :feed_event, null: false, foreign_key: true
      t.string :brand
      t.string :line_name
      t.string :product_name
      t.decimal :dose_ml_per_l
      t.decimal :dose_g_per_l
      t.text :notes

      t.timestamps
    end
  end
end
