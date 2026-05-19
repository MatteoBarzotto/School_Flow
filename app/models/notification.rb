class Notification < ApplicationRecord
  belongs_to :school

  enum :category, { payment: 0, capacity: 1, attendance: 2, follow_up: 3 }
  enum :priority, { low: 0, medium: 1, high: 2 }

  scope :unread, -> { where(read_at: nil) }
  scope :newest_first, -> { order(created_at: :desc) }

  validates :title, :body, presence: true

  def read?
    read_at.present?
  end
end
