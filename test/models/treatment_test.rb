require "test_helper"

class TreatmentTest < ActiveSupport::TestCase
  def owner
    @owner ||= Owner.create!(
      first_name: "O", last_name: "Wner",
      email: "owner_t_#{SecureRandom.hex(4)}@example.com",
      phone: "+56 9 0000 0000", address: "X"
    )
  end

  def pet
    @pet ||= Pet.create!(
      name: "rex", species: "dog", breed: "Mixed",
      date_of_birth: 1.year.ago.to_date, weight: 10,
      owner: owner
    )
  end

  def vet
    @vet ||= Vet.create!(
      first_name: "V", last_name: "Et",
      email: "vet_t_#{SecureRandom.hex(4)}@example.com",
      phone: "+56 2 0000 0000", specialization: "General Practice"
    )
  end

  def appointment
    @appointment ||= Appointment.create!(
      pet: pet, vet: vet,
      date: Time.current,
      reason: "Check-up",
      status: :in_progress
    )
  end

  def valid_attributes
    {
      appointment:     appointment,
      name:            "Vaccine",
      medication:      "Some medication",
      dosage:          "1 ml",
      administered_at: Time.current
    }
  end

  # --- Valid case ---

  test "is valid with all required attributes" do
    assert Treatment.new(valid_attributes).valid?
  end


  test "is invalid without name" do
    treatment = Treatment.new(valid_attributes.merge(name: nil))
    assert_not treatment.valid?
    assert_includes treatment.errors[:name], "can't be blank"
  end

  test "is invalid without administered_at" do
    treatment = Treatment.new(valid_attributes.merge(administered_at: nil))
    assert_not treatment.valid?
    assert_includes treatment.errors[:administered_at], "can't be blank"
  end

  test "is invalid without appointment" do
    treatment = Treatment.new(valid_attributes.merge(appointment: nil))
    assert_not treatment.valid?
    assert_includes treatment.errors[:appointment], "must exist"
  end
end
