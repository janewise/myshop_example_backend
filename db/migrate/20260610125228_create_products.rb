class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :title
      t.decimal :ong_price
      t.decimal :discount
      t.text :description
      t.integer :stock

      t.timestamps
    end
  end
end
