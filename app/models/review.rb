class Review < ApplicationRecord
  belongs_to :book
  belongs_to :user
  validates :book_id, presence: true
  validates :user_id, presence: true
  validates :rating, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 5 }
  validates :review, presence: true

  #Rails doesn't usualyl allow primary keys ot be changed, but it does allow this to work: User.where(id: 7).update_all id: 9
  attr_readonly :id

end
