class SessionsController < ApplicationController
    skip_before_action :authorized, only: [:new, :create]
    def new
    end
  
    def create

      random_session_id = SecureRandom.hex(10)
      
      #added code to check for admin
      admin = Admin.find_by_username(params[:username])
      if admin && admin.authenticate(params[:password])
        
        session[:user_id] = ADMIN_FLAG
        session[:sessionId] = random_session_id
        admin.update(sessionId: random_session_id)
        #puts admin.errors.full_messages
        redirect_to root_url
        return
      end
      
      

      #refactored to use more secure sessionId method. 

      user = User.find_by_username(params[:username])

      

      

      if user && user.authenticate(params[:password])
        user.update(sessionId: random_session_id)
        session[:user_id] = user.id
        session[:sessionId] = random_session_id
        redirect_to root_url
      else
        flash.now[:alert] = "Username or password is invalid"
        render "new", status: 401 #note that Turbo's purpose is to reduce page reloads. For redirects, Turbo expects a 303 redirect response. https://stackoverflow.com/questions/70400958/error-form-responses-must-redirect-to-another-location
        #
        #to remove turbo, https://stackoverflow.com/questions/70714904/rails-7-how-can-i-remove-turbo-completely
        return
      end
    end
  
    def destroy
      session[:user_id] = nil
      session[:sessionId] = nil
      redirect_to root_url
    end
  end
  