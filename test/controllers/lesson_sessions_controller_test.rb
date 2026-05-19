require "test_helper"

class LessonSessionsControllerTest < ActionDispatch::IntegrationTest
  test "creates lesson session" do
    assert_difference "LessonSession.count", 1 do
      post course_lesson_sessions_url(courses(:one)), params: {
        lesson_session: {
          starts_at: Time.current.next_week.change(hour: 17) + 2.days,
          duration_minutes: 60,
          topic: "Reading workshop"
        }
      }
    end

    assert_redirected_to course_url(courses(:one))
  end
end
