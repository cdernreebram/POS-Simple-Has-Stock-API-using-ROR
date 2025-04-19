class DocumentStatusesController < ApplicationController
  before_action :set_document_status, only: %i[ show update destroy ]

  # GET /document_statuses
  def index
    @document_statuses = DocumentStatus.all

    render json: @document_statuses
  end

  # GET /document_statuses/1
  def show
    render json: @document_status
  end

  # POST /document_statuses
  def create
    @document_status = DocumentStatus.new(document_status_params)

    if @document_status.save
      render json: @document_status, status: :created, location: @document_status
    else
      render json: @document_status.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /document_statuses/1
  def update
    if @document_status.update(document_status_params)
      render json: @document_status
    else
      render json: @document_status.errors, status: :unprocessable_entity
    end
  end

  # DELETE /document_statuses/1
  def destroy
    @document_status.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_document_status
      @document_status = DocumentStatus.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def document_status_params
      params.require(:document_status).permit(:name)
    end
end
