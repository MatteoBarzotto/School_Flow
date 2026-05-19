require "test_helper"

class InstructorPortalsControllerTest < ActionDispatch::IntegrationTest
  test "renders instructor workspace" do
    get instructor_portal_url

    assert_response :success
    assert_select "h1", "Panel instruktora"
  end
end
