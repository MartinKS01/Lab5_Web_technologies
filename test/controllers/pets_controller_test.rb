require "test_helper"

class PetsControllerTest < ActionDispatch::IntegrationTest
  setup do
    owner = Owner.create!(first_name: "Test", last_name: "User", email: "test_pets@test.com", phone: "123456789")
    @pet = Pet.create!(name: "Rex", species: "dog", breed: "Labrador", date_of_birth: "2020-01-01", weight: 10.0, owner: owner)
  end

  test "should get index" do
    get pets_url
    assert_response :success
  end

  test "should get show" do
    get pet_url(@pet)
    assert_response :success
  end
end