require "csv"

class CoursesController < ApplicationController
  before_action :set_course, only: [ :show, :edit, :update, :destroy ]

  def index
    @courses = current_school.courses.includes(:instructor, :enrollments).soonest_first
  end

  def show
    @enrollments = @course.enrollments.includes(:student, :payments).order(created_at: :desc)
    @available_students = current_school.students.where.not(id: @course.student_ids).order(:last_name, :first_name)
    @enrollment = @course.enrollments.new
    @lesson_session = @course.lesson_sessions.new(starts_at: Time.current.next_week.change(hour: 17), duration_minutes: 60)
    @lesson_sessions = @course.lesson_sessions.includes(attendances: { enrollment: :student }).recent_first.limit(6)

    respond_to do |format|
      format.html
      format.csv { send_data course_roster_csv, filename: "#{@course.title.parameterize}-roster.csv" }
    end
  end

  def new
    @course = current_school.courses.new(
      starts_on: Date.current.next_week,
      ends_on: Date.current.next_week + 3.months,
      capacity: 12,
      price_cents: 25000
    )
  end

  def edit
  end

  def create
    @course = current_school.courses.new(course_params)

    if @course.save
      redirect_to @course, notice: "Kurs został utworzony."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @course.update(course_params)
      redirect_to @course, notice: "Kurs został zaktualizowany."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @course.destroy
    redirect_to courses_path, notice: "Kurs został usunięty z katalogu."
  end

  private

  def set_course
    @course = current_school.courses.find(params[:id])
  end

  def course_params
    params.require(:course).permit(
      :instructor_id,
      :title,
      :category,
      :level,
      :starts_on,
      :ends_on,
      :capacity,
      :price_cents,
      :status
    )
  end

  def course_roster_csv
    CSV.generate(headers: true) do |csv|
      csv << [ "uczestnik", "email", "telefon", "status", "saldo_grosze", "frekwencja" ]
      @course.enrollments.includes(:student, :payments, :attendances).each do |enrollment|
        csv << [
          enrollment.student.full_name,
          enrollment.student.email,
          enrollment.student.phone,
          enrollment.status,
          enrollment.balance_cents,
          enrollment.attendance_rate
        ]
      end
    end
  end
end
