require "test_helper"

class ReportsControllerTest < ActionDispatch::IntegrationTest
  test "renders reports" do
    get reports_url

    assert_response :success
    assert_select "h1", "Raporty"
  end

  test "exports csv report" do
    get reports_url(format: :csv)

    assert_response :success
    assert_includes response.body, "metryka,wartosc"
  end
end
