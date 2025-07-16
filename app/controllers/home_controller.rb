class HomeController < ApplicationController
  skip_before_action :authorized, only: [:index] #if it didn't have skip_before_action, authorized method would run before index action of homecontroller. Creating an infinite loop. 
  def index
    #sets up instance variables
    current_user

    
    if @admin_flag
      redirect_to admins_path
    end

  end
end
