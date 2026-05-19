require "test_helper"

class CourseTest < ActiveSupport::TestCase
  test "requires end date after start date" do
    course = courses(:one)
    course.ends_on = course.starts_on - 1.day

    assert_not course.valid?
    assert_includes course.errors[:ends_on], "must be after the start date"
  end

  test "requires instructor from the same school" do
    course = courses(:one)
    course.instructor = instructors(:two)

    assert_not course.valid?
    assert_includes course.errors[:instructor], "must belong to the same school"
  end

  test "calculates remaining seats from active enrollments" do
    assert_equal 0, courses(:one).spots_left
  end
end
