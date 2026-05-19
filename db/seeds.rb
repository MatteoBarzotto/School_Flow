school = School.find_or_create_by!(slug: "active-academy") do |record|
  record.name = "Active Academy"
  record.contact_email = "hello@active-academy.test"
  record.subscription_plan = :growth
  record.status = :active
end

instructors = [
  [ "Anna Kowalska", "anna@active-academy.test", "English for teens" ],
  [ "Marek Nowak", "marek@active-academy.test", "Football fundamentals" ],
  [ "Julia Zielinska", "julia@active-academy.test", "Creative drawing" ]
].map do |name, email, specialty|
  school.instructors.find_or_create_by!(email: email) do |record|
    record.name = name
    record.specialty = specialty
  end
end

owner = school.users.find_or_create_by!(email: "owner@active-academy.test") do |record|
  record.name = "Weronika Admin"
  record.role = :owner
end

school.users.find_or_create_by!(email: "anna.instructor@active-academy.test") do |record|
  record.name = "Anna Instructor"
  record.role = :instructor
  record.instructor = instructors[0]
end

school.users.find_or_create_by!(email: "support@active-academy.test") do |record|
  record.name = "Support Team"
  record.role = :support
end

students = [
  [ "Lena", "Mazur", "lena.mazur@example.test", "+48 500 100 101", "Karolina Mazur" ],
  [ "Olek", "Wojcik", "olek.wojcik@example.test", "+48 500 100 102", "Pawel Wojcik" ],
  [ "Maja", "Lis", "maja.lis@example.test", "+48 500 100 103", "Ewa Lis" ],
  [ "Igor", "Krawczyk", "igor.krawczyk@example.test", "+48 500 100 104", "Tomasz Krawczyk" ]
].map do |first_name, last_name, email, phone, guardian_name|
  school.students.find_or_create_by!(email: email) do |record|
    record.first_name = first_name
    record.last_name = last_name
    record.phone = phone
    record.guardian_name = guardian_name
  end
end

courses = [
  {
    title: "English B1 Teens",
    category: "Language",
    level: "B1",
    starts_on: Date.current.next_week,
    ends_on: Date.current.next_week + 4.months,
    capacity: 10,
    price_cents: 32000,
    instructor: instructors[0],
    status: :published
  },
  {
    title: "Saturday Football Academy",
    category: "Sport",
    level: "Beginner",
    starts_on: Date.current.next_week + 2.days,
    ends_on: Date.current.next_week + 3.months,
    capacity: 14,
    price_cents: 28000,
    instructor: instructors[1],
    status: :published
  },
  {
    title: "Sketching Basics",
    category: "Art",
    level: "Open",
    starts_on: Date.current.next_month,
    ends_on: Date.current.next_month + 2.months,
    capacity: 8,
    price_cents: 22000,
    instructor: instructors[2],
    status: :draft
  }
].map do |attributes|
  school.courses.find_or_create_by!(title: attributes[:title]) do |record|
    record.assign_attributes(attributes)
  end
end

courses.first.enrollments.find_or_create_by!(student: students[0]) do |record|
  record.status = :active
  record.enrolled_on = Date.current - 8.days
end

courses.first.enrollments.find_or_create_by!(student: students[1]) do |record|
  record.status = :active
  record.enrolled_on = Date.current - 2.days
end

courses.second.enrollments.find_or_create_by!(student: students[2]) do |record|
  record.status = :active
  record.enrolled_on = Date.current - 1.day
end

students.first.student_notes.find_or_create_by!(body: "Opiekun poprosił o miesięczne podsumowanie postępów przed przedłużeniem kursu.") do |record|
  record.user = owner
  record.category = :guardian_contact
  record.follow_up_on = Date.current + 3.days
end

students.second.student_notes.find_or_create_by!(body: "Wysłano przypomnienie o płatności po lekcji próbnej.") do |record|
  record.user = owner
  record.category = :payment_follow_up
  record.follow_up_on = Date.current
end

lesson_topics = {
  courses.first => [ "Placement review", "Conversation drills", "Grammar clinic" ],
  courses.second => [ "Ball control basics", "Small-sided games", "Match review" ],
  courses.third => [ "Line and shape", "Light study" ]
}

lesson_topics.each do |course, topics|
  topics.each_with_index do |topic, index|
    lesson = course.lesson_sessions.find_or_create_by!(starts_at: course.starts_on.to_time + index.weeks + 17.hours) do |record|
      record.topic = topic
      record.duration_minutes = 60
      record.status = index.zero? ? :completed : :scheduled
    end

    lesson.attendances.includes(enrollment: :student).each_with_index do |attendance, attendance_index|
      next unless lesson.completed?

      attendance.update!(
        status: attendance_index.even? ? :present : :excused,
        note: attendance_index.even? ? "On time" : "Guardian reported absence"
      )
    end
  end
end

Payment.pending.find_each(&:refresh_overdue!)
Payment.first&.mark_paid!(payment_method: "card")
NotificationDigestJob.perform_now(school.id)
