class AddAverageRatingToBooks < ActiveRecord::Migration[7.2]
  def change
    add_column :books, :average_rating, :float
  end
end
