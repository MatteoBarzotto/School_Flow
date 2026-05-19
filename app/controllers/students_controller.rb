require "csv"

class StudentsController < ApplicationController
  before_action :set_student, only: [ :show, :edit, :update, :destroy ]

  def index
    @students = current_school.students.includes(:enrollments)
    @students = @students.where("first_name ILIKE :query OR last_name ILIKE :query OR email ILIKE :query", query: "%#{params[:query]}%") if params[:query].present?
    @students = @students.order(student_sort)
    @page = params.fetch(:page, 1).to_i.clamp(1, 100)
    @per_page = 8
    @total_pages = [ (@students.count / @per_page.to_f).ceil, 1 ].max
    @students = @students.offset((@page - 1) * @per_page).limit(@per_page)

    respond_to do |format|
      format.html
      format.csv { send_data students_csv, filename: "students-#{Date.current}.csv" }
    end
  end

  def show
    @enrollments = @student.enrollments.includes(:course, :payments).order(created_at: :desc)
    @student_note = @student.student_notes.new
    @student_notes = @student.student_notes.includes(:user).order(created_at: :desc)
  end

  def new
    @student = current_school.students.new
  end

  def edit
  end

  def create
    @student = current_school.students.new(student_params)

    if @student.save
      redirect_to @student, notice: "Uczestnik został dodany."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @student.update(student_params)
      redirect_to @student, notice: "Uczestnik został zaktualizowany."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @student.destroy
    redirect_to students_path, notice: "Uczestnik został usunięty."
  end

  private

  def set_student
    @student = current_school.students.find(params[:id])
  end

  def student_params
    params.require(:student).permit(:first_name, :last_name, :email, :phone, :guardian_name)
  end

  def student_sort
    {
      "name" => "last_name ASC, first_name ASC",
      "created" => "created_at DESC",
      "email" => "email ASC"
    }.fetch(params[:sort], "last_name ASC, first_name ASC")
  end

  def students_csv
    CSV.generate(headers: true) do |csv|
      csv << [ "uczestnik", "email", "telefon", "opiekun", "aktywne_zapisy", "ryzyko" ]
      current_school.students.includes(:enrollments).order(:last_name, :first_name).each do |student|
        csv << [
          student.full_name,
          student.email,
          student.phone,
          student.guardian_name,
          student.enrollments.active.count,
          student.risk_label
        ]
      end
    end
  end
end
