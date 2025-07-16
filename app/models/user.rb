class User < ApplicationRecord
  has_secure_password
  #alias_attribute :password_digest, :password
  #note - has_secure_password makes password in forms be put into the database as 
  #a password_digest column. You can get around this by doing the alias_attribute, 
  #but I just changed my database to match the password_digest .This is because bcrypt automatically converts the
  #password attribute in User to password_digest in the schema. 


  has_many :transactions
  has_many :reviews, dependent: :destroy
  
  validates :username, presence: true, uniqueness: { case_sensitive: true }
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }

  
  #https://stackoverflow.com/questions/66498165/ruby-on-rails-update-user-attributes-without-password
  # has_secure_password makes the password setter to this: 
  # If you set password to nil it will delete the password_digest
  # If you set password to nonempty string it will store password hash to password_digest attribute
  # When getting a user using find_by, the password in the user field is empty. 
  # The validate password triggers as a result when updating the user and not updating the password
  # To fix this, 
  # We need to remove the password validation presence. has_secure_password already validates this. 


  #validates :password, presence: true
  validates :name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: true }
  validates :credit_card_number, presence: true, format: { with: /\A\d+\z/, message: "only allows numbers"}

  #Rails doesn't usualyl allow primary keys ot be changed, but it does allow this to work: User.where(id: 7).update_all id: 9
  attr_readonly :id

end