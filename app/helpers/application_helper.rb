module ApplicationHelper
  # Fecha legible: "15 de marzo de 2026"
  MESES = %w[enero febrero marzo abril mayo junio julio agosto septiembre octubre noviembre diciembre].freeze

  def friendly_date(date)
    return "—" if date.blank?
    "#{date.day} de #{MESES[date.month - 1]} de #{date.year}"
  end

  # Fecha con hora: "15 de marzo de 2026 a las 10:30"
  def friendly_datetime(datetime)
    return "—" if datetime.blank?
    "#{datetime.day} de #{MESES[datetime.month - 1]} de #{datetime.year} a las #{datetime.strftime('%H:%M')}"
  end

  # Badge de Bootstrap con color y texto en español.
  def status_badge(appointment)
    config = {
      "scheduled"   => { label: "Agendada",    color: "primary" },
      "in_progress" => { label: "En progreso",  color: "warning text-dark" },
      "completed"   => { label: "Completada",   color: "success" },
      "cancelled"   => { label: "Cancelada",    color: "secondary" }
    }

    item = config[appointment.status] || { label: appointment.status, color: "light" }
    content_tag(:span, item[:label], class: "badge rounded-pill bg-#{item[:color]}")
  end

  # Nombre completo.
  def full_name(person)
    "#{person.first_name} #{person.last_name}"
  end

  # Emoji según especie.
  def species_emoji(species)
    case species
    when "Dog"    then "🐕"
    when "Cat"    then "🐈"
    when "Rabbit" then "🐇"
    else "🐾"
    end
  end
end
