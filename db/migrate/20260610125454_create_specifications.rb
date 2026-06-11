class CreateSpecifications < ActiveRecord::Migration[8.1]
  def change
    create_table :specifications do |t|
      t.references :product, null: false, foreign_key: true
      t.string :spec_title
      t.string :spec_data

      t.timestamps
    end
  end
end
