class CreateBooks < ActiveRecord::Migration[7.2]
  def change
    create_table :books do |t|
      t.integer :ISBN
      t.string :name
      t.string :author
      t.string :publisher
      t.decimal :price
      t.integer :stock

      t.timestamps
    end
  end
end
