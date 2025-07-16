class UsersController < ApplicationController
  before_action :set_user, only: %i[ show edit update destroy ]
  skip_before_action :authorized, only: [:new, :create, :index]

  before_action :adminSetUp, only: %i[ index ]

  # GET /users or /users.json
  def index
    @users = User.all
  end

  # GET /users/1 or /users/1.json
  def show

    if @current_user.id != params[:id].to_i
      redirect_to root_path 
      return

    end

  end

  # GET /users/new
  def new
    @user = User.new
  end

  # GET /users/1/edit
  def edit
  end

  # POST /users or /users.json
  def create
    @user = User.new(user_params)

    #users shouldn't be allowed to create accounts with the same username as admin. 
    if @user.username == ADMIN_USERNAME
      respond_to do |format|
        flash.now[:alert] = "Cannot create user with same username as admin"
          
        format.html { render :new, status: 405 }
        
        format.json { render json: {error: 'Cannot create user with same username as admin'}, status: 405 }
      end
      return
    end
    respond_to do |format|
      if @user.save
        format.html { redirect_to @user, notice: "User was successfully created." }
        format.json { render :show, status: :created, location: @user }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /users/1 or /users/1.json
  def update

    if @user.username == ADMIN_USERNAME
      respond_to do |format|
        flash.now[:alert] = "Edit admin information using edit admin functionality. Admins should not be able to create transactions, so should not have credit cards."
          
        format.html { render :new, status: 405 }
        
        format.json { render json: {error: 'Cannot edit user with same username as admin'}, status: 405 }
      end
      return
    end


    if !checkIfSameUserOrAdmin()
      respond_to do |format|
        flash[:alert] = "Unauthorized edit of different user." #haven't set up this message yet
        format.html { redirect_to users_path, status: 401}
        format.json { render json: @user.errors, status: 401 }
      end 
      return
    end

    if (user_params[:username] != @user.username) && !@admin_flag
      respond_to do |format|
        flash.now[:alert] = "Cannot change username of self"
        
        format.html { render :edit, status: 405 }
        
        format.json { render json: {error: 'Updating usernames is not allowed of self'}, status: 405 }

      end
      return
    end

    
    respond_to do |format|
      if @user.update(user_params)
        format.html { redirect_to @user, notice: "User was successfully updated." }
        format.json { render :show, status: :ok, location: @user }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /users/1 or /users/1.json
  def destroy
    
    #users shouldn't be allowed to create accounts with the same username as admin. 
    if @user.username == ADMIN_USERNAME
      respond_to do |format|
        flash.now[:alert] = "Cannot delete  user with same username as admin"
          
        format.html { render :new, status: 405 }
        
        format.json { render json: {error: 'Cannot delete user with same username as admin'}, status: 405 }
      end
      return
    end

    #if the current user's id is not equal to the user id and the current user is not admin...
    if !checkIfSameUserOrAdmin()
      respond_to do |format|
        flash[:alert] = "Unauthorized destroy of different user." #haven't set up this message yet
        format.html { redirect_to users_path, status: 401}
        format.json { render json: @user.errors, status: 401 }
      end 
      return
    end
    
    @user.destroy!

    respond_to do |format|
      format.html { redirect_to users_path, status: :see_other, notice: "User was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def user_params
      params.require(:user).permit(:username, :password, :name, :email, :address, :phone_number)
    end


    def checkIfSameUserOrAdmin()
      (@current_user.id == @user.id) || @admin_flag
    end
end
