class CreateTransactions < ActiveRecord::Migration[7.2]
  def change
    create_table :transactions, id: false do |t| #disable default id
      t.integer :transaction_number, primary_key: true #custom primary key
      t.references :book, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :credit_card_number
      t.string :address
      t.integer :phone_number
      t.integer :quantity
      t.decimal :total_price

      t.timestamps
    end
  end
end
