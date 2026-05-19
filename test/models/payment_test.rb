require "test_helper"

class PaymentTest < ActiveSupport::TestCase
  test "marks payment as paid" do
    payment = payments(:one)

    payment.mark_paid!(date: Date.current, payment_method: "blik")

    assert payment.paid?
    assert_equal Date.current, payment.paid_on
    assert_equal "blik", payment.payment_method
  end

  test "refreshes overdue pending payment" do
    payment = payments(:one)
    payment.update!(due_on: Date.current - 1.day)

    payment.refresh_overdue!

    assert payment.overdue?
  end
end
