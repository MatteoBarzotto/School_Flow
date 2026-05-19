require "csv"

class ReportsController < ApplicationController
  def show
    @courses = current_school.courses.includes(:instructor, :enrollments, :payments).soonest_first
    @payments = current_school.payments.includes(enrollment: [ :student, :course ]).order(:due_on)
    @students = current_school.students.includes(:enrollments).order(:last_name, :first_name)

    respond_to do |format|
      format.html
      format.csv { send_data csv_report, filename: "school-flow-report-#{Date.current}.csv" }
    end
  end

  private

  def csv_report
    CSV.generate(headers: true) do |csv|
      csv << [ "metryka", "wartosc" ]
      csv << [ "uczestnicy", @students.count ]
      csv << [ "opublikowane_kursy", @courses.published.count ]
      csv << [ "oplacony_przychod_grosze", @payments.paid.sum(:amount_cents) ]
      csv << [ "platnosci_po_terminie", @payments.overdue.count ]
      csv << [ "frekwencja", current_school.attendance_rate ]
    end
  end
end
