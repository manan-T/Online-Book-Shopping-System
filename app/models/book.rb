class Book < ApplicationRecord
  has_many :transactions
  has_many :reviews, dependent: :destroy
  validates :ISBN, presence: true, uniqueness: true
  validates :name, presence: true
  validates :author, presence: true
  validates :publisher, presence: true
  validates :price, presence: true
  validates :stock, presence: true
  #Rails doesn't usualyl allow primary keys ot be changed, but it does allow this to work: User.where(id: 7).update_all id: 9
  attr_readonly :id
end
