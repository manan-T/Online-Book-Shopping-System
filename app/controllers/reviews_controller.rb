class ReviewsController < ApplicationController
  before_action :set_review, only: %i[ show edit update destroy ]

  # GET /reviews or /reviews.json
  def index
    
    if params[:username].present?
      @reviews = Review.joins(:user).where(users: { username: params[:username]})
    elsif params[:book_name].present?
      @reviews = Review.joins(:book).where(books: { name: params[:book_name] })

    else
      @reviews = Review.all
    end
  end

  # GET /reviews/1 or /reviews/1.json
  def show
  end

  # GET /reviews/new
  def new
    @review = Review.new
    @review.book = Book.find(params[:book_id])
    @book_name = @review.book.name
    @book_ISBN = @review.book.ISBN
    @book_ID = @review.book.id
    #To set the book_id column in the database for a Review instance, you should use the association method
    #@review.book = @book  
    
  end

  # GET /reviews/1/edit
  def edit
    
    
  end

  # POST /reviews or /reviews.json
  def create
    @review = Review.new(review_params)



    if @review.book_id.nil? || @review.book_id == "" || !Transaction.exists?(book_id: @review.book_id, user_id: @current_user.id)
      respond_to do |format|
        flash[:alert] = "Can only review books already bought"
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @review.errors, status: :unprocessable_entity }
      end
      return
    end

    respond_to do |format|
      if @review.save


        #time to update average rating. 
        @book = @review.book
        if @book
          sum = 0.0
          count = 0
          @book.reviews.each{ |review|
            sum += review.rating
            count += 1
          }
          if count == 0
            @average_rating = 0
    
          else
            @average_rating = sum / count
          end
        end

        @book.update_column(:average_rating, @average_rating)



        format.html { redirect_to @review, notice: "Review was successfully created." }
        format.json { render :show, status: :created, location: @review }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @review.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /reviews/1 or /reviews/1.json
  def update
    
    if !@admin_flag && @review.user_id != @current_user.id
      respond_to do |format|
        flash.now[:alert] = "Cannot edit another user's review."
        format.html { render :edit, status: 401 }
        format.json { render json: @review.errors, status: 401 }
      end
      return
    end

      

    if review_params[:book_id].to_s != @review.book_id.to_s
      respond_to do |format|
        flash.now[:alert] = "Cannot change the book the review is referring to."
        format.html { render :edit, status: 401 }
        format.json { render json: @review.errors, status: 401 }
      end
      return
    end


    respond_to do |format|
      if @review.update(review_params)


        #time to update average rating of book
        @book = @review.book
        if @book
          sum = 0.0
          count = 0
          @book.reviews.each{ |review|
            sum += review.rating
            count += 1
          }
          if count == 0
            @average_rating = 0
    
          else
            @average_rating = sum / count
          end
        end

        @book.update_column(:average_rating, @average_rating)







        format.html { redirect_to @review, notice: "Review was successfully updated." }
        format.json { render :show, status: :ok, location: @review }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @review.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /reviews/1 or /reviews/1.json
  def destroy

    if !@admin_flag
      respond_to do |format|
        flash.now[:alert] = "Users cannot delete reviews."
        format.html { render :edit, status: 401 }
        format.json { render json: @review.errors, status: 401 }
      end
      return
    end

    @review.destroy!

    respond_to do |format|
      format.html { redirect_to reviews_path, status: :see_other, notice: "Review was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_review
      @review = Review.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def review_params
      params.require(:review).permit(:book_id, :user_id, :rating, :review)
    end
end
