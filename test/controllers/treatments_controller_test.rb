require "test_helper"

class TreatmentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @appointment = appointments(:past_completed)
    @treatment   = treatments(:vaccination)
  end

  test "should get new" do
    get new_appointment_treatment_url(@appointment)
    assert_response :success
  end

  test "should get edit" do
    get edit_appointment_treatment_url(@appointment, @treatment)
    assert_response :success
  end

  test "should create treatment with valid params" do
    assert_difference "Treatment.count", 1 do
      post appointment_treatments_url(@appointment), params: { treatment: {
        name:            "Antibiotic",
        medication:      "Amoxicillin",
        dosage:          "10 mg/kg",
        clinical_notes:  "<p>Twice a day for 5 days</p>",
        administered_at: Time.current
      } }
    end

    assert_redirected_to appointment_url(@appointment)
    assert_match(/successfully created/i, flash[:notice].to_s)

    # appointment_id was set from the URL, not from form input
    assert_equal @appointment.id, Treatment.last.appointment_id
  end

  test "should not create treatment with invalid params" do
    assert_no_difference "Treatment.count" do
      post appointment_treatments_url(@appointment), params: { treatment: {
        name:            "",
        medication:      "",
        dosage:          "",
        clinical_notes:  "",
        administered_at: nil
      } }
    end

    assert_response :unprocessable_entity
  end

  test "should update treatment with valid params" do
    patch appointment_treatment_url(@appointment, @treatment),
          params: { treatment: { dosage: "Updated dosage" } }

    assert_redirected_to appointment_url(@appointment)
    assert_equal "Updated dosage", @treatment.reload.dosage
  end

  test "should not update treatment with invalid params" do
    patch appointment_treatment_url(@appointment, @treatment),
          params: { treatment: { name: "" } }
    assert_response :unprocessable_entity
  end

  test "should destroy treatment" do
    assert_difference "Treatment.count", -1 do
      delete appointment_treatment_url(@appointment, @treatment)
    end

    assert_redirected_to appointment_url(@appointment)
  end
end
