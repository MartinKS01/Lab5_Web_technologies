require "test_helper"

class AppointmentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    owner = Owner.create!(first_name: "Test", last_name: "User", email: "test_appt@test.com", phone: "123456789")
    pet = Pet.create!(name: "Rex", species: "dog", breed: "Labrador", date_of_birth: "2020-01-01", weight: 10.0, owner: owner)
    vet = Vet.create!(first_name: "Ana", last_name: "Garcia", email: "ana_ctrl@test.com", phone: "998143276", specialization: "General Practice")
    @appointment = Appointment.create!(pet: pet, vet: vet, date: DateTime.now + 1, reason: "Checkup", status: :scheduled)
  end

  test "should get index" do
    get appointments_url
    assert_response :success
  end

  test "should get show" do
    get appointment_url(@appointment)
    assert_response :success
  end
end