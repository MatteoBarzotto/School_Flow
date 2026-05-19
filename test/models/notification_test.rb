require "test_helper"

class NotificationTest < ActiveSupport::TestCase
  test "detects unread notification" do
    assert_not notifications(:one).read?
    assert notifications(:two).read?
  end
end
