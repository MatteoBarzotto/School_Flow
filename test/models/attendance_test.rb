require "test_helper"

class AttendanceTest < ActiveSupport::TestCase
  test "requires enrollment from the same course as lesson" do
    attendance = lesson_sessions(:one).attendances.new(enrollment: enrollments(:two), status: :present)

    assert_not attendance.valid?
    assert_includes attendance.errors[:enrollment], "must belong to the lesson course"
  end
end
