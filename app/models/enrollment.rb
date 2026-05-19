class Enrollment < ApplicationRecord
  belongs_to :course
  belongs_to :student
  has_many :payments, dependent: :destroy
  has_many :attendances, dependent: :destroy
  has_many :lesson_sessions, through: :attendances

  enum :status, { active: 0, waitlisted: 1, cancelled: 2, completed: 3 }

  before_validation :set_default_enrolled_on
  after_create :create_initial_payment

  validates :enrolled_on, presence: true
  validates :student_id, uniqueness: { scope: :course_id }
  validate :student_belongs_to_course_school
  validate :course_has_capacity, if: :active?

  def balance_cents
    payments.pending.sum(:amount_cents) + payments.overdue.sum(:amount_cents)
  end

  def attendance_rate
    marked = attendances.where.not(status: :unknown)
    return 0 if marked.empty?

    (marked.present.count.to_f / marked.count * 100).round
  end

  private

  def set_default_enrolled_on
    self.enrolled_on ||= Date.current
  end

  def student_belongs_to_course_school
    return if student.blank? || course.blank? || student.school_id == course.school_id

    errors.add(:student, "must belong to the same school as the course")
  end

  def course_has_capacity
    return if course.blank?

    active_count = course.enrollments.active.where.not(id: id).count
    errors.add(:base, "course is already full") if active_count >= course.capacity
  end

  def create_initial_payment
    return if course.price_cents.zero?

    payments.create!(
      amount_cents: course.price_cents,
      due_on: enrolled_on + 7.days,
      status: :pending
    )
  end
end
