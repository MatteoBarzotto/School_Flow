class School < ApplicationRecord
  has_many :instructors, dependent: :destroy
  has_many :users, dependent: :destroy
  has_many :courses, dependent: :destroy
  has_many :students, dependent: :destroy
  has_many :enrollments, through: :courses
  has_many :payments, through: :enrollments
  has_many :lesson_sessions, through: :courses
  has_many :attendances, through: :lesson_sessions
  has_many :student_notes, through: :students
  has_many :notifications, dependent: :destroy

  enum :subscription_plan, { starter: 0, growth: 1, pro: 2 }
  enum :status, { active: 0, trial: 1, paused: 2 }

  before_validation :build_slug

  validates :name, :slug, :contact_email, presence: true
  validates :slug, uniqueness: true
  validates :contact_email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }

  def expected_revenue_cents
    courses.published.sum(:price_cents)
  end

  def attendance_rate
    marked = attendances.where.not(status: :unknown)
    return 0 if marked.empty?

    (marked.present.count.to_f / marked.count * 100).round
  end

  private

  def build_slug
    self.slug = name.to_s.parameterize if slug.blank? && name.present?
  end
end
