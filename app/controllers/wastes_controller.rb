class WastesController < ApplicationController
  before_action :set_waste, only: %i[ show update destroy ]

  # GET /wastes
  def index
    @wastes = Waste.all

    render json: @wastes
  end

  # GET /wastes/1
  def show
    render json: @waste
  end

  # POST /wastes
  def create
    @waste = Waste.new(waste_params)

    if @waste.save
      render json: @waste, status: :created, location: @waste
    else
      render json: @waste.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /wastes/1
  def update
    if @waste.update(waste_params)
      render json: @waste
    else
      render json: @waste.errors, status: :unprocessable_entity
    end
  end

  # DELETE /wastes/1
  def destroy
    @waste.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_waste
      @waste = Waste.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    # def waste_params
    #   params.require(:waste).permit(:document_type_id, :doc_no, :doc_date, :total_qty, :document_status_id)
    # end

    def waste_params
      params.require(:waste).permit(
        :document_type_id, 
        :doc_no, 
        :doc_dat, 
        :total_qty,
        :warehouse_id,
        :document_status_id,
        waste_items_attributes: [
          :id, 
          :product_id,
          :qty,
        ]
      )
    end
end
