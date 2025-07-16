class AdminsController < ApplicationController
  skip_before_action :authorized
  before_action :adminSetUp
  before_action :set_admin, only: %i[ show edit update destroy ]


  #for all invalid methods for admin, redirects to home#index

  # GET /admins or /admins.json
  def index
  end

  # GET /admins/1 or /admins/1.json
  def show
    if !@admin_flag
      redirect_to root_path 
      return
    end
  end


  # GET /admins/new
  def new
    redirect_to root_path 
    return
  end

  # GET /admins/1/edit
  def edit
  end

  # POST /admins or /admins.json
  def create
    redirect_to root_path 
    return
  end

  # PATCH/PUT /admins/1 or /admins/1.json
  def update
    respond_to do |format|

      #should not be able to update username, password, or id
      if admin_params.key?(:username) || admin_params.key?(:password) || admin_params.key?(:id)
        flash.now[:alert] = "Cannot change username, password, or id of admin"
        
        format.html { render :edit, status: 405 }
        
        format.json { render json: {error: 'Updating usernames is not allowed'}, status: 405 }
        
        
        #note - if we return right here, we get a completed 204 No Content. Rails automatically sets up the format.html or format.json depending on the format. 
        #so always make format.html and format.json last last. 
      
      elsif @admin.update(admin_params)

        # Find the user with the username 'admin'
        user = User.find_by(username: ADMIN_USERNAME)

        # Check if the user exists and update the email and name
        if user
          user.update(admin_params)
        end


        format.html { redirect_to @admin, notice: "Admin was successfully updated." }
        format.json { render :show, status: :ok, location: @admin }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @admin.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /admins/1 or /admins/1.json
  def destroy
    #no one should be able to delete admin. Only DB admin should be able to. 
    redirect_to root_path 
    return
  end

    private
    # Use callbacks to share common setup or constraints between actions.
    def set_admin
      @admin = Admin.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def admin_params
      params.require(:admin).permit(:username, :password, :name, :email)
    end
end