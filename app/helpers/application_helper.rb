module ApplicationHelper
  def money(cents)
    number_to_currency(cents.to_i / 100.0, unit: "zł", separator: ",", delimiter: " ", format: "%n %u")
  end

  def label_for(value)
    {
      "active" => "aktywny",
      "published" => "opublikowany",
      "paid" => "opłacona",
      "trial" => "okres próbny",
      "draft" => "roboczy",
      "pending" => "oczekuje",
      "waitlisted" => "lista rezerwowa",
      "overdue" => "po terminie",
      "absent" => "nieobecny",
      "cancelled" => "anulowany",
      "archived" => "archiwalny",
      "completed" => "zakończony",
      "scheduled" => "zaplanowana",
      "present" => "obecny",
      "excused" => "usprawiedliwiony",
      "unknown" => "nieoznaczony",
      "healthy" => "bez ryzyka",
      "on track" => "w normie",
      "payment risk" => "ryzyko płatności",
      "attendance risk" => "ryzyko frekwencji",
      "low attendance" => "niska frekwencja",
      "almost full" => "prawie pełny",
      "full" => "pełny",
      "high" => "wysoki",
      "medium" => "średni",
      "low" => "niski",
      "owner" => "właściciel",
      "instructor" => "instruktor",
      "support" => "obsługa",
      "general" => "ogólna",
      "guardian_contact" => "kontakt z opiekunem",
      "payment_follow_up" => "płatność",
      "learning_progress" => "postępy",
      "payment" => "płatność",
      "capacity" => "miejsca",
      "attendance" => "frekwencja",
      "follow_up" => "follow-up"
    }.fetch(value.to_s, value.to_s.humanize)
  end

  def badge_class(status)
    {
      "active" => "bg-emerald-100 text-emerald-800",
      "published" => "bg-emerald-100 text-emerald-800",
      "paid" => "bg-emerald-100 text-emerald-800",
      "trial" => "bg-sky-100 text-sky-800",
      "draft" => "bg-zinc-100 text-zinc-700",
      "pending" => "bg-amber-100 text-amber-800",
      "waitlisted" => "bg-amber-100 text-amber-800",
      "overdue" => "bg-rose-100 text-rose-800",
      "absent" => "bg-rose-100 text-rose-800",
      "cancelled" => "bg-zinc-200 text-zinc-700",
      "archived" => "bg-zinc-200 text-zinc-700",
      "completed" => "bg-indigo-100 text-indigo-800",
      "scheduled" => "bg-sky-100 text-sky-800",
      "present" => "bg-emerald-100 text-emerald-800",
      "excused" => "bg-indigo-100 text-indigo-800",
      "unknown" => "bg-zinc-100 text-zinc-700",
      "healthy" => "bg-emerald-100 text-emerald-800",
      "on track" => "bg-emerald-100 text-emerald-800",
      "payment risk" => "bg-rose-100 text-rose-800",
      "attendance risk" => "bg-amber-100 text-amber-800",
      "low attendance" => "bg-amber-100 text-amber-800",
      "almost full" => "bg-sky-100 text-sky-800",
      "full" => "bg-rose-100 text-rose-800",
      "high" => "bg-rose-100 text-rose-800",
      "medium" => "bg-amber-100 text-amber-800",
      "low" => "bg-zinc-100 text-zinc-700"
    }.fetch(status.to_s, "bg-zinc-100 text-zinc-700")
  end
end
