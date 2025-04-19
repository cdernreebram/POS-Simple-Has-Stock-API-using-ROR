require "test_helper"

class WastesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @waste = wastes(:one)
  end

  test "should get index" do
    get wastes_url, as: :json
    assert_response :success
  end

  test "should create waste" do
    assert_difference("Waste.count") do
      post wastes_url, params: { waste: { doc_date: @waste.doc_date, doc_no: @waste.doc_no, document_status_id: @waste.document_status_id, document_type_id: @waste.document_type_id, total_qty: @waste.total_qty } }, as: :json
    end

    assert_response :created
  end

  test "should show waste" do
    get waste_url(@waste), as: :json
    assert_response :success
  end

  test "should update waste" do
    patch waste_url(@waste), params: { waste: { doc_date: @waste.doc_date, doc_no: @waste.doc_no, document_status_id: @waste.document_status_id, document_type_id: @waste.document_type_id, total_qty: @waste.total_qty } }, as: :json
    assert_response :success
  end

  test "should destroy waste" do
    assert_difference("Waste.count", -1) do
      delete waste_url(@waste), as: :json
    end

    assert_response :no_content
  end
end
