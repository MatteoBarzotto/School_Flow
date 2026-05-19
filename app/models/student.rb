class Student < ApplicationRecord
  belongs_to :school
  has_many :enrollments, dependent: :destroy
  has_many :courses, through: :enrollments
  has_many :payments, through: :enrollments
  has_many :student_notes, dependent: :destroy

  validates :first_name, :last_name, :email, :phone, presence: true
  validates :email, uniqueness: { scope: :school_id }, format: { with: URI::MailTo::EMAIL_REGEXP }

  def full_name
    "#{first_name} #{last_name}"
  end

  def risk_label
    return "payment risk" if payments.overdue.exists?
    return "attendance risk" if enrollment_attendance_rate.positive? && enrollment_attendance_rate < 70

    "healthy"
  end

  def enrollment_attendance_rate
    marked = attendances.where.not(status: :unknown)
    return 0 if marked.empty?

    (marked.present.count.to_f / marked.count * 100).round
  end

  private

  def attendances
    Attendance.joins(:enrollment).where(enrollments: { student_id: id })
  end
end
