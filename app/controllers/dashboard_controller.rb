class DashboardController < ApplicationController
  def index
    @courses = current_school.courses.includes(:instructor, :enrollments).soonest_first
    @students = current_school.students.order(:last_name, :first_name)
    @payments_due = current_school.payments.includes(enrollment: [ :student, :course ]).pending.order(:due_on).limit(8)
    @overdue_payments = current_school.payments.overdue.count
    @paid_revenue_cents = current_school.payments.paid.sum(:amount_cents)
    @upcoming_lessons = current_school.lesson_sessions.includes(course: :instructor).upcoming.limit(5)
    @attendance_rate = current_school.attendance_rate
    @notifications = current_school.notifications.unread.newest_first.limit(6)
  end
end
