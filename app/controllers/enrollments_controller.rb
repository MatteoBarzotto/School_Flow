class EnrollmentsController < ApplicationController
  def create
    course = current_school.courses.find(params[:course_id])
    enrollment = course.enrollments.new(enrollment_params)

    if enrollment.save
      redirect_to course, notice: "Uczestnik został zapisany na kurs."
    else
      redirect_to course, alert: enrollment.errors.full_messages.to_sentence
    end
  end

  def update
    enrollment = current_school.enrollments.find(params[:id])

    if enrollment.update(enrollment_params)
      redirect_back fallback_location: enrollment.course, notice: "Zapis został zaktualizowany."
    else
      redirect_back fallback_location: enrollment.course, alert: enrollment.errors.full_messages.to_sentence
    end
  end

  def destroy
    enrollment = current_school.enrollments.find(params[:id])
    course = enrollment.course
    enrollment.destroy
    redirect_to course, notice: "Zapis został usunięty."
  end

  private

  def enrollment_params
    params.require(:enrollment).permit(:student_id, :status, :notes)
  end
end
