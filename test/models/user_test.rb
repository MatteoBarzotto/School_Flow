require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "instructor role requires instructor profile" do
    user = schools(:one).users.new(
      name: "Missing Instructor",
      email: "missing@example.test",
      role: :instructor
    )

    assert_not user.valid?
    assert_includes user.errors[:instructor], "must be selected for instructor users"
  end
end
