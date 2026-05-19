class Attendance < ApplicationRecord
  belongs_to :lesson_session
  belongs_to :enrollment

  enum :status, { unknown: 0, present: 1, absent: 2, excused: 3 }

  validates :enrollment_id, uniqueness: { scope: :lesson_session_id }
  validate :enrollment_matches_lesson_course

  private

  def enrollment_matches_lesson_course
    return if enrollment.blank? || lesson_session.blank? || enrollment.course_id == lesson_session.course_id

    errors.add(:enrollment, "must belong to the lesson course")
  end
end
