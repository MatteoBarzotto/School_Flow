class User < ApplicationRecord
  belongs_to :school
  belongs_to :instructor, optional: true
  has_many :student_notes, dependent: :restrict_with_error

  enum :role, { owner: 0, instructor: 1, support: 2 }

  validates :name, :email, presence: true
  validates :email, uniqueness: { scope: :school_id }, format: { with: URI::MailTo::EMAIL_REGEXP }
  validate :instructor_role_has_instructor

  private

  def instructor_role_has_instructor
    return unless instructor? && instructor.blank?

    errors.add(:instructor, "must be selected for instructor users")
  end
end
