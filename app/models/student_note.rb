class StudentNote < ApplicationRecord
  belongs_to :student
  belongs_to :user

  enum :category, { general: 0, guardian_contact: 1, payment_follow_up: 2, learning_progress: 3 }

  validates :body, presence: true
end
