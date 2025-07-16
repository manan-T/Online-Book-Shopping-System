class Transaction < ApplicationRecord
  belongs_to :book
  belongs_to :user
  validates :book_id, presence: true
  validates :user_id, presence: true
  validates :credit_card_number, presence: true, format: { with: /\A\d+\z/, message: "only allows numbers"}
  validates :address, presence: true
  validates :phone_number, presence: true
  validates :quantity, presence: true
  validates :total_price, presence: true

  #Rails doesn't usualyl allow primary keys ot be changed, but it does allow this to work: User.where(id: 7).update_all id: 9
  attr_readonly :id


  before_save :check_stock_and_reduce

  private

  def check_stock_and_reduce
    if book.stock >= quantity
      book.stock -= quantity
      book.save  # Save the updated stock for the book
    else
      errors.add(:quantity, "is more than available stock")
      throw(:abort)  # Prevent the transaction from saving
    end
  end

end
