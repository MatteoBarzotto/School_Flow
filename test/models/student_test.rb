require "test_helper"

class StudentTest < ActiveSupport::TestCase
  test "returns full name" do
    assert_equal "Lena Mazur", students(:one).full_name
  end
end
