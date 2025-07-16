class ApplicationController < ActionController::Base

  helper_method :current_user
  before_action :authorized
  helper_method :logged_in?
 
  ADMIN_FLAG = -1


  ADMIN_USERNAME = "admin"
 
  def current_user

    #the previous session authentication involved just passing in user id to a session, which is obviously unsafe 
    #(as users can impersonate other users)

    #https uses ssl or tls to encrypt data atransmitted between client and server. Even if someone interfcepts packets, they will not
    #be able to read the contents without decryption keys. 
    #websites cannot also see cookies of other websites. So this method of authentication is safe. 
    
    #note that instance variables only last till end of request, and are only set for the view if called inside a controller API endpoint method. 
    @admin_flag = nil

    if session[:user_id]
      
      if session[:user_id] == ADMIN_FLAG
        
        @admin = Admin.find_by(sessionId: session[:sessionId])
        
        if !@admin.nil?
          @current_user = User.find_by(username: @admin.username)
          if @current_user.nil?
            @admin = nil
          else
            #puts @current_user
            @admin_flag = ADMIN_FLAG
          end

          
          
          return @current_user
        end
      else



        #will only be set if both conditions are true
        @current_user ||= User.find_by(id: session[:user_id], sessionId: session[:sessionId])
        
        
      end
      
      #remove the below - you shouldn't be able to fake a user id in the session. 
      #@current_user ||= User.find(session[:user_id])
    else
      
      @current_user = nil
    end
  end

  def logged_in?
    !current_user.nil?
  end
 
  def authorized
    redirect_to root_path unless logged_in?
  end

  #If admin, sets field. If not, redirects .
  def adminSetUp
    redirect_to root_path unless (logged_in? && @admin_flag)
  end


  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
end
