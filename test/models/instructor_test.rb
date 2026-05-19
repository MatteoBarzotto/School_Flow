require "test_helper"

class InstructorTest < ActiveSupport::TestCase
  test "requires unique email inside one school" do
    instructor = instructors(:one).school.instructors.new(
      name: "Another Anna",
      email: instructors(:one).email,
      specialty: "English"
    )

    assert_not instructor.valid?
    assert_includes instructor.errors[:email], "jest już zajęty"
  end
end
