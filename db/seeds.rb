# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


#clear existing records
Admin.destroy_all
# Create the admin record
admin = Admin.create(
  username: 'admin',
  password: 'adminpassword',
  name: 'Eric Jun',
  email: 'esjun@ncsu.edu'
)

if !admin.persisted?
  puts "Something went wrong while creating admin."
end

#creates a new User record representing the admin. 
User.where(username: 'admin').delete_all

user = User.create(
  username: 'admin',
  password: 'adminpassword',
  name: 'Eric Jun',
  email: 'esjun@ncsu.edu'
)
#note that User.create always returns nil, whether or not the instance is persisted in database. 

if !user.persisted?
  puts "Something went wrong while creating user."
end