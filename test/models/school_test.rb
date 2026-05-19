require "test_helper"

class SchoolTest < ActiveSupport::TestCase
  test "builds slug from name" do
    school = School.new(name: "North Star School", contact_email: "north@example.test")

    assert school.valid?
    assert_equal "north-star-school", school.slug
  end
end
