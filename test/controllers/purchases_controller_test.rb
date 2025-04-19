require "test_helper"

class PurchasesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @purchase = purchases(:one)
  end

  test "should get index" do
    get purchases_url, as: :json
    assert_response :success
  end

  test "should create purchase" do
    assert_difference("Purchase.count") do
      post purchases_url, params: { purchase: { doc_date: @purchase.doc_date, doc_no: @purchase.doc_no, document_status_id: @purchase.document_status_id, document_type_id: @purchase.document_type_id, supplier_id: @purchase.supplier_id, total_price: @purchase.total_price, total_qty: @purchase.total_qty, warehouse_id: @purchase.warehouse_id } }, as: :json
    end

    assert_response :created
  end

  test "should show purchase" do
    get purchase_url(@purchase), as: :json
    assert_response :success
  end

  test "should update purchase" do
    patch purchase_url(@purchase), params: { purchase: { doc_date: @purchase.doc_date, doc_no: @purchase.doc_no, document_status_id: @purchase.document_status_id, document_type_id: @purchase.document_type_id, supplier_id: @purchase.supplier_id, total_price: @purchase.total_price, total_qty: @purchase.total_qty, warehouse_id: @purchase.warehouse_id } }, as: :json
    assert_response :success
  end

  test "should destroy purchase" do
    assert_difference("Purchase.count", -1) do
      delete purchase_url(@purchase), as: :json
    end

    assert_response :no_content
  end
end
