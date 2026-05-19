class Payment < ApplicationRecord
  belongs_to :enrollment

  enum :status, { pending: 0, paid: 1, overdue: 2, void: 3 }

  validates :amount_cents, numericality: { only_integer: true, greater_than: 0 }
  validates :due_on, presence: true
  validate :paid_on_requires_paid_status

  scope :due_soon, -> { pending.where(due_on: Date.current..7.days.from_now.to_date).order(:due_on) }

  def mark_paid!(date: Date.current, payment_method: "transfer")
    update!(status: :paid, paid_on: date, payment_method: payment_method)
  end

  def refresh_overdue!
    overdue! if pending? && due_on < Date.current
  end

  private

  def paid_on_requires_paid_status
    return if paid_on.blank? || paid?

    errors.add(:paid_on, "can only be set for paid payments")
  end
end
