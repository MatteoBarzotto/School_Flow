require "test_helper"

class StudentsControllerTest < ActionDispatch::IntegrationTest
  test "renders index" do
    get students_url

    assert_response :success
    assert_select "h1", "Uczestnicy"
  end

  test "exports students csv" do
    get students_url(format: :csv)

    assert_response :success
    assert_includes response.body, "uczestnik,email,telefon"
  end

  test "renders show" do
    get student_url(students(:one))

    assert_response :success
    assert_select "h1", students(:one).full_name
  end

  test "creates student" do
    assert_difference "Student.count", 1 do
      post students_url, params: {
        student: {
          first_name: "Nina",
          last_name: "Zajac",
          email: "nina.zajac@example.test",
          phone: "+48 500 100 109",
          guardian_name: "Adam Zajac"
        }
      }
    end

    assert_redirected_to student_url(Student.last)
  end
end
