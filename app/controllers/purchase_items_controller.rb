class PurchaseItemsController < ApplicationController
  before_action :set_purchase_item, only: %i[ show update destroy ]

  # GET /purchase_items
  def index
    @purchase_items = PurchaseItem.all

    render json: @purchase_items
  end

  # GET /purchase_items/1
  def show
    render json: @purchase_item
  end

  # POST /purchase_items
  def create
    @purchase_item = PurchaseItem.new(purchase_item_params)

    if @purchase_item.save
      render json: @purchase_item, status: :created, location: @purchase_item
    else
      render json: @purchase_item.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /purchase_items/1
  def update
    if @purchase_item.update(purchase_item_params)
      render json: @purchase_item
    else
      render json: @purchase_item.errors, status: :unprocessable_entity
    end
  end

  # DELETE /purchase_items/1
  def destroy
    @purchase_item.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_purchase_item
      @purchase_item = PurchaseItem.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def purchase_item_params
      params.require(:purchase_item).permit(:purchase_id, :product_id, :qty, :unit_price, :price)
    end
end
