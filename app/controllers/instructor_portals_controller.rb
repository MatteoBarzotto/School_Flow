class InstructorPortalsController < ApplicationController
  def show
    @instructor = current_user.instructor || current_school.instructors.first
    @courses = current_school.courses.where(instructor: @instructor).includes(:enrollments, :lesson_sessions)
    @today_lessons = @instructor.courses.joins(:lesson_sessions)
      .merge(LessonSession.where(starts_at: Time.current.all_day))
      .includes(:lesson_sessions)
    @upcoming_lessons = LessonSession.joins(:course)
      .where(courses: { instructor_id: @instructor.id })
      .upcoming
      .limit(8)
  end
end
