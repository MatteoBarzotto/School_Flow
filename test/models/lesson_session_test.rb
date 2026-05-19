require "test_helper"

class LessonSessionTest < ActiveSupport::TestCase
  test "prepares attendance list for active enrollments" do
    course = courses(:one)
    course.update!(capacity: 3)
    student = course.school.students.create!(
      first_name: "Nina",
      last_name: "Zajac",
      email: "nina.zajac.lesson@example.test",
      phone: "+48 500 100 109"
    )
    enrollment = course.enrollments.create!(student: student, status: :active)

    lesson = course.lesson_sessions.create!(
      starts_at: Time.current.next_week.change(hour: 16),
      duration_minutes: 60,
      topic: "Speaking lab"
    )

    assert_includes lesson.attendances.map(&:enrollment), enrollment
  end

  test "calculates attendance rate from marked records" do
    lesson = lesson_sessions(:one)
    lesson.attendances.create!(
      enrollment: courses(:one).enrollments.create!(
        student: courses(:one).school.students.create!(
          first_name: "Tomek",
          last_name: "Urban",
          email: "tomek.urban@example.test",
          phone: "+48 500 100 110"
        ),
        status: :waitlisted
      ),
      status: :absent
    )

    assert_equal 50, lesson.attendance_rate
  end
end
