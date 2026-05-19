class LessonSession < ApplicationRecord
  belongs_to :course
  has_many :attendances, dependent: :destroy
  has_many :enrollments, through: :attendances

  enum :status, { scheduled: 0, completed: 1, cancelled: 2 }

  scope :upcoming, -> { where("starts_at >= ?", Time.current).order(:starts_at) }
  scope :recent_first, -> { order(starts_at: :desc) }

  validates :starts_at, :topic, presence: true
  validates :starts_at, uniqueness: { scope: :course_id }
  validates :duration_minutes, numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 240 }

  after_create :prepare_attendance_list

  def attendance_rate
    marked = attendances.where.not(status: :unknown)
    return 0 if marked.empty?

    (marked.present.count.to_f / marked.count * 100).round
  end

  private

  def prepare_attendance_list
    course.enrollments.active.find_each do |enrollment|
      attendances.find_or_create_by!(enrollment: enrollment)
    end
  end
end
