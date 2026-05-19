# SchoolFlow

SchoolFlow is a Ruby on Rails app for managing a small education business: courses, participants, enrollments, lessons, attendance, payments and day-to-day follow-ups.

I built it as a portfolio project close to the domain of school-management SaaS products. The goal was not to make another generic CRUD app, but to model a realistic workflow: a school opens a course, enrolls students, tracks capacity, schedules lessons, marks attendance, follows up with guardians and keeps an eye on payments.

## Screenshots

### Operations dashboard

![Operations dashboard](docs/screenshots/dashboard.png)

### Course details, enrollments and attendance

![Course details](docs/screenshots/course-details.png)

### Reports

![Reports](docs/screenshots/reports.png)

### Student CRM timeline

![Student CRM](docs/screenshots/student-crm.png)

## What the app does

- Shows an operations dashboard with course, revenue, payment and attendance metrics.
- Manages courses with instructors, status, dates, capacity and pricing.
- Tracks students, guardians, enrollments and open balances.
- Prevents duplicate enrollments and protects courses from overbooking.
- Creates the initial payment automatically after a student enrolls.
- Schedules lesson sessions and prepares attendance lists for active enrollments.
- Marks attendance as present, absent, excused or unknown.
- Calculates attendance rates for lessons, courses, students and the whole school.
- Generates operational notifications for overdue payments, low attendance, follow-ups and almost-full courses.
- Adds CRM notes to student profiles with optional follow-up dates.
- Provides an instructor workspace focused on upcoming lessons and course health.
- Exports CSV reports, course rosters and student lists.
- Adds lightweight search, sorting and pagination to the student list.

## Stack

- Ruby 3.4.9
- Rails 7.2
- PostgreSQL
- Hotwire: Turbo + Stimulus
- Tailwind CSS
- Active Job
- Minitest
- RuboCop

## Domain model

The main models are:

- `School`
- `User`
- `Instructor`
- `Course`
- `Student`
- `Enrollment`
- `Payment`
- `LessonSession`
- `Attendance`
- `Notification`
- `StudentNote`

Some examples of business rules handled in the models:

- a student cannot be enrolled twice in the same course,
- an active enrollment cannot exceed course capacity,
- a course instructor must belong to the same school,
- an attendance record must belong to an enrollment from the same course,
- instructor users must be connected to an instructor profile,
- overdue payments and low attendance can generate operational notifications.

## Code structure

- `app/models` - Active Record models, validations and domain methods.
- `app/controllers` - Rails controllers for courses, students, enrollments, payments, reports and operations.
- `app/services/notification_generator.rb` - service object for operational alerts.
- `app/jobs` - background jobs for overdue payments and notification digests.
- `app/views` - ERB views styled with Tailwind.
- `app/javascript/controllers/course_filter_controller.js` - Stimulus filtering for courses.
- `db/migrate` - database schema changes.
- `test` - model, controller, job and service tests.

## Setup

```bash
bundle install
bin/rails db:create db:migrate db:seed
bin/dev
```

The seed data creates a demo school with instructors, students, courses, lessons, attendance, payments, notifications and CRM notes.

## Tests and quality

Run the test suite:

```bash
bin/rails test
```

Run RuboCop:

```bash
bin/rubocop
```

Current status:

- 39 tests
- 90 assertions
- 0 failures
- 0 RuboCop offenses

## Design decisions

I kept the app intentionally Rails-native. Most of the work is handled through Active Record, ERB, Tailwind, Turbo and small Stimulus controllers. For this type of product, that keeps the code easy to review and avoids unnecessary frontend complexity.

The UI is in Polish because the target users are Polish school operators. Internally, enum values stay in English, while helpers translate statuses and risk labels for the interface.

## What I would add next

- Real authentication and authorization, probably with Devise plus Pundit.
- Sidekiq and Redis for production background jobs.
- Better audit history for payments and attendance changes.
- More advanced reporting by month and course category.
- System tests for the most important user flows.
