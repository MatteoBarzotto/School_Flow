require "test_helper"

class AttendancesControllerTest < ActionDispatch::IntegrationTest
  test "updates attendance status" do
    patch attendance_url(attendances(:one)), params: { attendance: { status: "absent", note: "Joined remotely" } }

    assert_redirected_to course_url(attendances(:one).lesson_session.course)
    assert attendances(:one).reload.absent?
  end
end
