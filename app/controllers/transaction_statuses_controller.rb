class TransactionStatusesController < ApplicationController
  before_action :set_transaction_status, only: %i[ show update destroy ]

  # GET /transaction_statuses
  def index
    @transaction_statuses = TransactionStatus.all

    render json: @transaction_statuses
  end

  # GET /transaction_statuses/1
  def show
    render json: @transaction_status
  end

  # POST /transaction_statuses
  def create
    @transaction_status = TransactionStatus.new(transaction_status_params)

    if @transaction_status.save
      render json: @transaction_status, status: :created, location: @transaction_status
    else
      render json: @transaction_status.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /transaction_statuses/1
  def update
    if @transaction_status.update(transaction_status_params)
      render json: @transaction_status
    else
      render json: @transaction_status.errors, status: :unprocessable_entity
    end
  end

  # DELETE /transaction_statuses/1
  def destroy
    @transaction_status.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_transaction_status
      @transaction_status = TransactionStatus.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def transaction_status_params
      params.require(:transaction_status).permit(:name)
    end
end
