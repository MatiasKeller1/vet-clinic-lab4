module ApplicationHelper
  # Fecha legible: "March 15, 2026"
  def friendly_date(date)
    return "—" if date.blank?
    date.strftime("%B %d, %Y")
  end

  # Fecha con hora: "March 15, 2026 at 10:30"
  def friendly_datetime(datetime)
    return "—" if datetime.blank?
    datetime.strftime("%B %d, %Y at %H:%M")
  end

  # Badge de Bootstrap con color según el status del appointment.
  def status_badge(appointment)
    colors = {
      "scheduled"   => "primary",
      "in_progress" => "warning text-dark",
      "completed"   => "success",
      "cancelled"   => "secondary"
    }

    badge_class = colors[appointment.status] || "light"
    content_tag(:span, appointment.status.humanize, class: "badge rounded-pill bg-#{badge_class}")
  end

  # Nombre completo de un owner o vet.
  def full_name(person)
    "#{person.first_name} #{person.last_name}"
  end
end
