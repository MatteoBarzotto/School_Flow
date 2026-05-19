# SchoolFlow

SchoolFlow to aplikacja Ruby on Rails do zarządzania małą szkołą zajęciową: kursami, uczestnikami, zapisami, lekcjami, obecnościami, płatnościami i codziennymi follow-upami.

Projekt powstał jako aplikacja portfolio bliska domenie systemów SaaS dla szkół językowych, sportowych i artystycznych. Nie chciałem robić kolejnego prostego CRUD-a, tylko pokazać pełniejszy workflow: szkoła otwiera kurs, zapisuje uczestników, pilnuje miejsc, planuje zajęcia, oznacza obecność, kontaktuje się z opiekunami i kontroluje płatności.

## Zrzuty ekranu

### Pulpit operacyjny

![Pulpit operacyjny](docs/screenshots/dashboard.png)

### Szczegóły kursu, zapisy i obecności

![Szczegóły kursu](docs/screenshots/course-details.png)

### Raporty

![Raporty](docs/screenshots/reports.png)

### Profil uczestnika i notatki CRM

![Profil uczestnika](docs/screenshots/student-crm.png)

## Co robi aplikacja

- Pokazuje pulpit operacyjny z metrykami kursów, przychodu, płatności i frekwencji.
- Pozwala zarządzać kursami: instruktor, status, terminy, limit miejsc i cena.
- Przechowuje uczestników, opiekunów, zapisy i otwarte salda.
- Blokuje podwójny zapis tego samego uczestnika na ten sam kurs.
- Pilnuje limitu miejsc przy aktywnych zapisach.
- Automatycznie tworzy pierwszą płatność po zapisaniu uczestnika na kurs.
- Pozwala planować lekcje i automatycznie przygotowuje listy obecności.
- Obsługuje obecności: obecny, nieobecny, usprawiedliwiony, nieoznaczony.
- Liczy frekwencję dla lekcji, kursów, uczestników i całej szkoły.
- Generuje alerty operacyjne: zaległe płatności, niska frekwencja, follow-upy i prawie pełne kursy.
- Dodaje notatki CRM na profilu uczestnika, także z datą follow-upu.
- Ma panel instruktora z jego kursami i nadchodzącymi zajęciami.
- Eksportuje raporty, listy uczestników i listy kursów do CSV.
- Ma proste wyszukiwanie, sortowanie i paginację uczestników.

## Stack

- Ruby 3.4.9
- Rails 7.2
- PostgreSQL
- Hotwire: Turbo + Stimulus
- Tailwind CSS
- Active Job
- Minitest
- RuboCop

## Model domeny

Główne modele:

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

Przykładowe reguły biznesowe obsługiwane w modelach:

- uczestnik nie może być zapisany dwa razy na ten sam kurs,
- aktywny zapis nie może przekroczyć limitu miejsc,
- instruktor kursu musi należeć do tej samej szkoły,
- obecność musi dotyczyć zapisu z tego samego kursu co lekcja,
- użytkownik z rolą instruktora musi być połączony z profilem instruktora,
- zaległe płatności i niska frekwencja mogą generować alerty operacyjne.

## Struktura kodu

- `app/models` - modele Active Record, relacje, walidacje i metody domenowe.
- `app/controllers` - kontrolery Rails dla kursów, uczestników, zapisów, płatności, raportów i operacji.
- `app/services/notification_generator.rb` - service object generujący alerty operacyjne.
- `app/jobs` - joby dla zaległych płatności i digestu powiadomień.
- `app/views` - widoki ERB ostylowane Tailwindem.
- `app/javascript/controllers/course_filter_controller.js` - filtr kursów napisany w Stimulusie.
- `db/migrate` - migracje bazy danych.
- `test` - testy modeli, kontrolerów, jobów i service objecta.

## Uruchomienie lokalnie

```bash
bundle install
bin/rails db:create db:migrate db:seed
bin/dev
```

Seed tworzy przykładową szkołę, instruktorów, uczestników, kursy, lekcje, obecności, płatności, powiadomienia i notatki CRM.

## Testy i jakość kodu

Uruchomienie testów:

```bash
bin/rails test
```

Uruchomienie RuboCopa:

```bash
bin/rubocop
```

Aktualny stan:

- 39 testów
- 90 asercji
- 0 błędów testów
- 0 RuboCop offenses

## Decyzje techniczne

Aplikacja jest celowo możliwie railsowa. Większość logiki opiera się o Active Record, ERB, Tailwind, Turbo i małe kontrolery Stimulus. Przy takim typie produktu to ułatwia review kodu i nie dokłada niepotrzebnej złożoności frontendowej.

Interfejs jest po polsku, bo docelowym użytkownikiem są operatorzy polskich szkół. Wewnątrz kodu wartości enumów zostają po angielsku, a helper tłumaczy statusy i etykiety ryzyka na potrzeby UI.

## Co dodałbym dalej

- Prawdziwe logowanie i autoryzację, np. Devise + Pundit.
- Sidekiq i Redis dla jobów w środowisku produkcyjnym.
- Dokładniejszy audit log dla zmian płatności i obecności.
- Raporty miesięczne po kategoriach kursów.
- Testy systemowe dla najważniejszych ścieżek użytkownika.
