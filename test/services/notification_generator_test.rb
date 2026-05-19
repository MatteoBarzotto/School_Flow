require "test_helper"

class NotificationGeneratorTest < ActiveSupport::TestCase
  test "creates follow up notification" do
    assert_difference "Notification.count", 2 do
      NotificationGenerator.new(schools(:one)).call
    end

    assert Notification.where(category: :follow_up).exists?
  end
end
