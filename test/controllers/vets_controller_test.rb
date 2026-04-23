require "test_helper"

class VetsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @vet = Vet.create!(first_name: "Ana", last_name: "Garcia", email: "test_vet@test.com", phone: "998143276", specialization: "General Practice")
  end

  test "should get index" do
    get vets_url
    assert_response :success
  end

  test "should get show" do
    get vet_url(@vet)
    assert_response :success
  end
end