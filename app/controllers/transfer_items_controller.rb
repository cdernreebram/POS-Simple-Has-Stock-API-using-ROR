class TransferItemsController < ApplicationController
  before_action :set_transfer_item, only: %i[ show update destroy ]

  # GET /transfer_items
  def index
    @transfer_items = TransferItem.all

    render json: @transfer_items
  end

  # GET /transfer_items/1
  def show
    render json: @transfer_item
  end

  # POST /transfer_items
  def create
    @transfer_item = TransferItem.new(transfer_item_params)

    if @transfer_item.save
      render json: @transfer_item, status: :created, location: @transfer_item
    else
      render json: @transfer_item.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /transfer_items/1
  def update
    if @transfer_item.update(transfer_item_params)
      render json: @transfer_item
    else
      render json: @transfer_item.errors, status: :unprocessable_entity
    end
  end

  # DELETE /transfer_items/1
  def destroy
    @transfer_item.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_transfer_item
      @transfer_item = TransferItem.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def transfer_item_params
      params.require(:transfer_item).permit(:transfer_id, :product_id, :qty)
    end
end
