require "test_helper"

class TransactionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @transaction = transactions(:one)
  end

  test "should get index" do
    get transactions_url, as: :json
    assert_response :success
  end

  test "should create transaction" do
    assert_difference("Transaction.count") do
      post transactions_url, params: { transaction: { balance_qty: @transaction.balance_qty, begin_balance_qty: @transaction.begin_balance_qty, dec_qty: @transaction.dec_qty, document_type_id: @transaction.document_type_id, inc_qty: @transaction.inc_qty, product_id: @transaction.product_id, ref_no: @transaction.ref_no, transaction_date: @transaction.transaction_date, transaction_status_id: @transaction.transaction_status_id } }, as: :json
    end

    assert_response :created
  end

  test "should show transaction" do
    get transaction_url(@transaction), as: :json
    assert_response :success
  end

  test "should update transaction" do
    patch transaction_url(@transaction), params: { transaction: { balance_qty: @transaction.balance_qty, begin_balance_qty: @transaction.begin_balance_qty, dec_qty: @transaction.dec_qty, document_type_id: @transaction.document_type_id, inc_qty: @transaction.inc_qty, product_id: @transaction.product_id, ref_no: @transaction.ref_no, transaction_date: @transaction.transaction_date, transaction_status_id: @transaction.transaction_status_id } }, as: :json
    assert_response :success
  end

  test "should destroy transaction" do
    assert_difference("Transaction.count", -1) do
      delete transaction_url(@transaction), as: :json
    end

    assert_response :no_content
  end
end
