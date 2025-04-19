require "test_helper"

class TransactionStatusesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @transaction_status = transaction_statuses(:one)
  end

  test "should get index" do
    get transaction_statuses_url, as: :json
    assert_response :success
  end

  test "should create transaction_status" do
    assert_difference("TransactionStatus.count") do
      post transaction_statuses_url, params: { transaction_status: { name: @transaction_status.name } }, as: :json
    end

    assert_response :created
  end

  test "should show transaction_status" do
    get transaction_status_url(@transaction_status), as: :json
    assert_response :success
  end

  test "should update transaction_status" do
    patch transaction_status_url(@transaction_status), params: { transaction_status: { name: @transaction_status.name } }, as: :json
    assert_response :success
  end

  test "should destroy transaction_status" do
    assert_difference("TransactionStatus.count", -1) do
      delete transaction_status_url(@transaction_status), as: :json
    end

    assert_response :no_content
  end
end
