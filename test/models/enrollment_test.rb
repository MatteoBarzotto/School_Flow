require "test_helper"

class EnrollmentTest < ActiveSupport::TestCase
  test "creates initial pending payment" do
    course = courses(:one)
    course.update!(capacity: 3)
    student = course.school.students.create!(
      first_name: "Olek",
      last_name: "Wojcik",
      email: "olek.wojcik@example.test",
      phone: "+48 500 100 102"
    )

    enrollment = course.enrollments.create!(student: student, status: :active)

    assert_equal 1, enrollment.payments.count
    assert_equal course.price_cents, enrollment.payments.first.amount_cents
    assert enrollment.payments.first.pending?
  end

  test "prevents active enrollment when course is full" do
    student = courses(:one).school.students.create!(
      first_name: "Igor",
      last_name: "Krawczyk",
      email: "igor.krawczyk@example.test",
      phone: "+48 500 100 104"
    )

    enrollment = courses(:one).enrollments.new(student: student, status: :active)

    assert_not enrollment.valid?
    assert_includes enrollment.errors[:base], "course is already full"
  end

  test "requires student from the same school" do
    enrollment = courses(:one).enrollments.new(student: students(:two), status: :waitlisted)

    assert_not enrollment.valid?
    assert_includes enrollment.errors[:student], "must belong to the same school as the course"
  end
end
