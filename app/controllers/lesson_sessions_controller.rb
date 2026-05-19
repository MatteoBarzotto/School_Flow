class LessonSessionsController < ApplicationController
  def create
    course = current_school.courses.find(params[:course_id])
    lesson_session = course.lesson_sessions.new(lesson_session_params)

    if lesson_session.save
      redirect_to course, notice: "Zajęcia zostały zaplanowane."
    else
      redirect_to course, alert: lesson_session.errors.full_messages.to_sentence
    end
  end

  private

  def lesson_session_params
    params.require(:lesson_session).permit(:starts_at, :duration_minutes, :topic, :status)
  end
end
