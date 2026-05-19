class PaymentOverdueRefreshJob < ApplicationJob
  queue_as :default

  def perform
    Payment.pending.where("due_on < ?", Date.current).find_each(&:refresh_overdue!)
  end
end
