class BooksController < ApplicationController


  #the before_action and skip_before_action callbacks in Rails are format-agnostic by default.
  skip_before_action :authorized, only: [:new, :create, :edit, :update, :destroy]
  before_action :set_book, only: %i[ show edit update destroy ]

  before_action :adminSetUp, only: %i[new create edit update destroy]
  
  #note - index is still a method to just get a list of books, so it's RESTful. 
  # GET /books or /books.json
  def index

    

    
    if params[:average_rating].present?

      average_rating = params[:average_rating].to_f


      bookArr = []
      allBooks = Book.all

      
      allBooks.each{ |book|
        # sum = 0.0
        # count = 0
        # book.reviews.each{ |review|
        #   sum += review.rating
        #   count += 1
        # }
        # if sum >= average_rating * count - 0.0001
        #   bookArr.append(book)
        # end

        if !book.average_rating.nil? && book.average_rating > average_rating
          bookArr.append(book)

        end
      }
      @books = Book.where(id: bookArr.map{|x|x.id})
      #map(&:id) will turn your array of objects to an array containing only their id's. 
      #And passing an array to a where clause will generate a SQL IN statement that looks something like:
      #SELECT .... WHERE `my_models`.id IN (2, 3, 4, 6, ....
    elsif params[:author].present?
      @books = Book.where(author: params[:author])
    else
      @books = Book.all

    end
  end

  # GET /books/1 or /books/1.json
  def show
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

  end

  # GET /books/new
  def new
    @book = Book.new
  end

  # GET /books/1/edit
  def edit
  end

  # POST /books or /books.json
  def create

    #shouldn't be able to create books if not admin. 
    if !@admin_flag
      respond_to do |format|
        @books = Book.all
        format.html { render :index, status: 401 }
        format.json { render json: @book.errors, status: 401 }
      end
      return
      
    end
    @book = Book.new(book_params)

    respond_to do |format|
      if @book.save
        format.html { redirect_to @book, notice: "Book was successfully created." }
        format.json { render :show, status: :created, location: @book }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @book.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /books/1 or /books/1.json
  def update
    respond_to do |format|
      if @book.update(book_params)
        format.html { redirect_to @book, notice: "Book was successfully updated." }
        format.json { render :show, status: :ok, location: @book }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @book.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /books/1 or /books/1.json
  def destroy
    @book.destroy!

    respond_to do |format|
      format.html { redirect_to books_path, status: :see_other, notice: "Book was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_book
      
      @book = Book.find(params[:id])


    end

    # Only allow a list of trusted parameters through.
    def book_params
      params.require(:book).permit(:ISBN, :name, :author, :publisher, :price, :stock)
    end


end
