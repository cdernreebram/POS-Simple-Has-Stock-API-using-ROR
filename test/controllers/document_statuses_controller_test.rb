require "test_helper"

class DocumentStatusesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @document_status = document_statuses(:one)
  end

  test "should get index" do
    get document_statuses_url, as: :json
    assert_response :success
  end

  test "should create document_status" do
    assert_difference("DocumentStatus.count") do
      post document_statuses_url, params: { document_status: { name: @document_status.name } }, as: :json
    end

    assert_response :created
  end

  test "should show document_status" do
    get document_status_url(@document_status), as: :json
    assert_response :success
  end

  test "should update document_status" do
    patch document_status_url(@document_status), params: { document_status: { name: @document_status.name } }, as: :json
    assert_response :success
  end

  test "should destroy document_status" do
    assert_difference("DocumentStatus.count", -1) do
      delete document_status_url(@document_status), as: :json
    end

    assert_response :no_content
  end
end
