require "test_helper"

class TransferItemsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @transfer_item = transfer_items(:one)
  end

  test "should get index" do
    get transfer_items_url, as: :json
    assert_response :success
  end

  test "should create transfer_item" do
    assert_difference("TransferItem.count") do
      post transfer_items_url, params: { transfer_item: { product_id: @transfer_item.product_id, qty: @transfer_item.qty, transfer_id: @transfer_item.transfer_id } }, as: :json
    end

    assert_response :created
  end

  test "should show transfer_item" do
    get transfer_item_url(@transfer_item), as: :json
    assert_response :success
  end

  test "should update transfer_item" do
    patch transfer_item_url(@transfer_item), params: { transfer_item: { product_id: @transfer_item.product_id, qty: @transfer_item.qty, transfer_id: @transfer_item.transfer_id } }, as: :json
    assert_response :success
  end

  test "should destroy transfer_item" do
    assert_difference("TransferItem.count", -1) do
      delete transfer_item_url(@transfer_item), as: :json
    end

    assert_response :no_content
  end
end
