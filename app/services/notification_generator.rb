class NotificationGenerator
  def initialize(school)
    @school = school
  end

  def call
    payment_notifications
    capacity_notifications
    attendance_notifications
    follow_up_notifications
  end

  private

  attr_reader :school

  def payment_notifications
    school.payments.overdue.includes(enrollment: :student).find_each do |payment|
      create_once!(
        title: "Płatność po terminie: #{payment.enrollment.student.full_name}",
        body: "#{payment.enrollment.student.full_name} ma zaległą płatność na #{payment.amount_cents / 100} zł.",
        category: :payment,
        priority: :high
      )
    end
  end

  def capacity_notifications
    school.courses.published.includes(:enrollments).find_each do |course|
      next unless course.spots_left <= 2

      create_once!(
        title: "Kurs prawie pełny: #{course.title}",
        body: "#{course.title} ma jeszcze #{course.spots_left} wolne miejsca.",
        category: :capacity,
        priority: :medium
      )
    end
  end

  def attendance_notifications
    school.courses.published.find_each do |course|
      next unless course.attendance_rate.positive? && course.attendance_rate < 70

      create_once!(
        title: "Niska frekwencja: #{course.title}",
        body: "Frekwencja w kursie #{course.title} spadła do #{course.attendance_rate}%.",
        category: :attendance,
        priority: :medium
      )
    end
  end

  def follow_up_notifications
    school.student_notes.where(follow_up_on: ..Date.current).find_each do |note|
      create_once!(
        title: "Follow-up: #{note.student.full_name}",
        body: note.body.truncate(120),
        category: :follow_up,
        priority: :low
      )
    end
  end

  def create_once!(attributes)
    school.notifications.find_or_create_by!(title: attributes[:title]) do |notification|
      notification.assign_attributes(attributes)
    end
  end
end
