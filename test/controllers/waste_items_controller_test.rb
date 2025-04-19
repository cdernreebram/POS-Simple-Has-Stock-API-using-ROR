require "test_helper"

class WasteItemsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @waste_item = waste_items(:one)
  end

  test "should get index" do
    get waste_items_url, as: :json
    assert_response :success
  end

  test "should create waste_item" do
    assert_difference("WasteItem.count") do
      post waste_items_url, params: { waste_item: { product_id: @waste_item.product_id, qty: @waste_item.qty, waste_id: @waste_item.waste_id } }, as: :json
    end

    assert_response :created
  end

  test "should show waste_item" do
    get waste_item_url(@waste_item), as: :json
    assert_response :success
  end

  test "should update waste_item" do
    patch waste_item_url(@waste_item), params: { waste_item: { product_id: @waste_item.product_id, qty: @waste_item.qty, waste_id: @waste_item.waste_id } }, as: :json
    assert_response :success
  end

  test "should destroy waste_item" do
    assert_difference("WasteItem.count", -1) do
      delete waste_item_url(@waste_item), as: :json
    end

    assert_response :no_content
  end
end
