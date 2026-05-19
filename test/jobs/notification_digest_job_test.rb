require "test_helper"

class NotificationDigestJobTest < ActiveJob::TestCase
  test "runs notification generator" do
    assert_difference "Notification.count", 2 do
      NotificationDigestJob.perform_now(schools(:one).id)
    end
  end
end
