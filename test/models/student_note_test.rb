require "test_helper"

class StudentNoteTest < ActiveSupport::TestCase
  test "requires body" do
    note = student_notes(:one)
    note.body = ""

    assert_not note.valid?
  end
end
