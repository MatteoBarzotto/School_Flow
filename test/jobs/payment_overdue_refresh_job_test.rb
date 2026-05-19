require "test_helper"

class PaymentOverdueRefreshJobTest < ActiveJob::TestCase
  test "marks overdue pending payments" do
    payment = payments(:one)
    payment.update!(due_on: Date.current - 2.days)

    PaymentOverdueRefreshJob.perform_now

    assert payment.reload.overdue?
  end
end
