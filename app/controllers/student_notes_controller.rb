class StudentNotesController < ApplicationController
  def create
    student = current_school.students.find(params[:student_id])
    note = student.student_notes.new(student_note_params.merge(user: current_user))

    if note.save
      redirect_to student, notice: "Notatka CRM została dodana."
    else
      redirect_to student, alert: note.errors.full_messages.to_sentence
    end
  end

  private

  def student_note_params
    params.require(:student_note).permit(:category, :body, :follow_up_on)
  end
end
