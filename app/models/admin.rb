class Admin < ApplicationRecord
    has_secure_password
    validates :username, presence: true, uniqueness: { case_sensitive: true }
    #validates :password, presence: true
    validates :name, presence: true
    validates :email, presence: true, uniqueness: { case_sensitive: true }

    #Rails doesn't usualyl allow primary keys ot be changed, but it does allow this to work: User.where(id: 7).update_all id: 9
    attr_readonly :id

    #defined custom validation for maximum entries of admins. 
    MAX_ENTRIES = 1 

    validate :maximum_entries
  
    private
  
    def maximum_entries
      if Admin.count > MAX_ENTRIES
        errors.add(:base, "Maximum number of admins (#{MAX_ENTRIES}) reached")
      end
    end


end
