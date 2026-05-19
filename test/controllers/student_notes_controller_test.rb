require "test_helper"

class StudentNotesControllerTest < ActionDispatch::IntegrationTest
  test "creates crm note" do
    assert_difference "StudentNote.count", 1 do
      post student_student_notes_url(students(:one)), params: {
        student_note: {
          category: "guardian_contact",
          body: "Parent wants a callback next week.",
          follow_up_on: Date.current + 1.week
        }
      }
    end

    assert_redirected_to student_url(students(:one))
  end
end
