require "test_helper"

class CoursesControllerTest < ActionDispatch::IntegrationTest
  test "renders index" do
    get courses_url

    assert_response :success
    assert_select "h1", "Kursy"
  end

  test "renders show" do
    get course_url(courses(:one))

    assert_response :success
    assert_select "h1", courses(:one).title
  end

  test "exports course roster csv" do
    get course_url(courses(:one), format: :csv)

    assert_response :success
    assert_includes response.body, "uczestnik,email,telefon"
  end

  test "creates course" do
    assert_difference "Course.count", 1 do
      post courses_url, params: {
        course: {
          instructor_id: instructors(:one).id,
          title: "English C1 Adults",
          category: "Language",
          level: "C1",
          starts_on: Date.current.next_month,
          ends_on: Date.current.next_month + 3.months,
          capacity: 10,
          price_cents: 42000,
          status: "published"
        }
      }
    end

    assert_redirected_to course_url(Course.last)
  end
end
