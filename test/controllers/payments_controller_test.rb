require "test_helper"

class PaymentsControllerTest < ActionDispatch::IntegrationTest
  test "marks payment as paid" do
    patch payment_url(payments(:one)), params: { payment: { status: "paid", payment_method: "card" } }

    assert_redirected_to course_url(payments(:one).enrollment.course)
    assert payments(:one).reload.paid?
  end
end
