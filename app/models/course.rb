class Course < ApplicationRecord
  belongs_to :school
  belongs_to :instructor
  has_many :enrollments, dependent: :destroy
  has_many :students, through: :enrollments
  has_many :payments, through: :enrollments
  has_many :lesson_sessions, dependent: :destroy
  has_many :attendances, through: :lesson_sessions

  enum :status, { draft: 0, published: 1, archived: 2 }

  scope :upcoming, -> { where("starts_on >= ?", Date.current).order(:starts_on) }
  scope :soonest_first, -> { order(:starts_on, :title) }

  validates :title, :category, :level, :starts_on, :ends_on, presence: true
  validates :capacity, numericality: { only_integer: true, greater_than: 0 }
  validates :price_cents, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validate :ends_after_start
  validate :instructor_belongs_to_school

  def active_enrollments_count
    enrollments.active.count
  end

  def spots_left
    [ capacity - active_enrollments_count, 0 ].max
  end

  def full?
    spots_left.zero?
  end

  def revenue_cents
    payments.paid.sum(:amount_cents)
  end

  def attendance_rate
    marked = attendances.where.not(status: :unknown)
    return 0 if marked.empty?

    (marked.present.count.to_f / marked.count * 100).round
  end

  def next_lesson
    lesson_sessions.upcoming.first
  end

  def risk_label
    return "full" if full?
    return "low attendance" if attendance_rate.positive? && attendance_rate < 70
    return "almost full" if spots_left <= 2

    "on track"
  end

  private

  def ends_after_start
    return if starts_on.blank? || ends_on.blank? || ends_on >= starts_on

    errors.add(:ends_on, "must be after the start date")
  end

  def instructor_belongs_to_school
    return if instructor.blank? || school.blank? || instructor.school_id == school_id

    errors.add(:instructor, "must belong to the same school")
  end
end
