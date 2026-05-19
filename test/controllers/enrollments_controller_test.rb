require "test_helper"

class EnrollmentsControllerTest < ActionDispatch::IntegrationTest
  test "creates waitlisted enrollment" do
    student = schools(:one).students.create!(
      first_name: "Nina",
      last_name: "Zajac",
      email: "nina.zajac@example.test",
      phone: "+48 500 100 109"
    )

    assert_difference "Enrollment.count", 1 do
      post course_enrollments_url(courses(:one)), params: {
        enrollment: {
          student_id: student.id,
          status: "waitlisted",
          notes: "Interested in next group"
        }
      }
    end

    assert_redirected_to course_url(courses(:one))
  end

  test "updates enrollment status" do
    patch enrollment_url(enrollments(:one)), params: { enrollment: { status: "completed" } }

    assert_redirected_to course_url(enrollments(:one).course)
    assert enrollments(:one).reload.completed?
  end
end
