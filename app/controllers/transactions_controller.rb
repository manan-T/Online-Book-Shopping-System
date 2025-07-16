class TransactionsController < ApplicationController
  before_action :set_transaction, only: %i[ show edit update destroy ]

  # GET /transactions or /transactions.json
  def index
    @transactions = Transaction.all
  end

  # GET /transactions/1 or /transactions/1.json
  def show
  end

  # GET /transactions/new
  def new
    # Pre-fill transaction with current user details
    @transaction = Transaction.new(
      user: current_user,
      credit_card_number: current_user.credit_card_number,
      address: current_user.address,
      phone_number: current_user.phone_number
    )
  end
  

  # GET /transactions/1/edit
  def edit
    redirect_to root_path 
    return
  
  end

  def create

    flash[:alert] = ""
    flash[:notice] = ""
    # Expecting an array of transactions
    puts params
    params["[transactions]"].each do |transaction_param|
      @transaction = Transaction.new(transaction_params_on_item(transaction_param))
      
      @transaction.user_id = @current_user.id

      
      if @transaction.book_id != "" && !@transaction.quantity.nil?
        @transaction.total_price = Book.find(@transaction.book_id).price * @transaction.quantity
        if @transaction.save
          flash[:notice] = flash[:notice] + "Transaction for #{@transaction.book.name} completed\n | "
        else
          flash[:alert] = flash[:alert] + "Transaction for #{@transaction.book.name} failed. \n#{@transaction.errors.full_messages.to_sentence}\n | "
        end
      else
        flash[:alert] = flash[:alert] + "Transaction for #{@transaction.book_id.present? ? @transaction.book.name : "unknown book name "} failed. Please select a book and select a quantity of the book to purchase. | "
      end


    end



    # Redirect or render as appropriate

    respond_to do |format|
      if flash[:alert] == ""
          
        format.html { render new_transaction_path, notice: flash[:notice], alert: flash[:alert] }

      else
        format.html { render new_transaction_path, status: 405, notice: flash[:notice], alert: flash[:alert] }
        
      end
    end

  end



  # PATCH/PUT /transactions/1 or /transactions/1.json
  def update
    #shouldn't be able to edit transactions
    redirect_to root_path 
    return
  end

  # DELETE /transactions/1 or /transactions/1.json
  def destroy
    #only admin should be able to delete transactions
    if !@admin_flag
      redirect_to root_path 
      return
    end
    @transaction.destroy!

    respond_to do |format|
      format.html { redirect_to transactions_path, status: :see_other, notice: "Transaction was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_transaction
      @transaction = Transaction.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def transaction_params
      params.require(:transaction).permit(:book_id, :user_id, :credit_card_number, :address, :phone_number, :quantity, :total_price)
    end

    # Only allow a list of trusted parameters through.
    def transaction_params_on_item(item)
      item.permit(:book_id, :user_id, :credit_card_number, :address, :phone_number, :quantity, :total_price)
    end
end
