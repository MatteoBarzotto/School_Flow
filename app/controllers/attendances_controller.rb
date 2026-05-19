class AttendancesController < ApplicationController
  def update
    attendance = current_school.attendances.find(params[:id])

    if attendance.update(attendance_params)
      redirect_back fallback_location: attendance.lesson_session.course, notice: "Obecność została zaktualizowana."
    else
      redirect_back fallback_location: attendance.lesson_session.course, alert: attendance.errors.full_messages.to_sentence
    end
  end

  private

  def attendance_params
    params.require(:attendance).permit(:status, :note)
  end
end
