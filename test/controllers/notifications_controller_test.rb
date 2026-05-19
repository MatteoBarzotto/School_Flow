require "test_helper"

class NotificationsControllerTest < ActionDispatch::IntegrationTest
  test "marks notification as read" do
    patch notification_url(notifications(:one))

    assert_redirected_to root_url
    assert notifications(:one).reload.read?
  end
end
