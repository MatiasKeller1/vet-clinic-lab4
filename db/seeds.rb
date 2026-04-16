# db/seeds.rb
# ============================================================
# VetClinic - Seed Data (Lab 3)
# ============================================================

puts "Limpiando base de datos..."
Treatment.destroy_all
Appointment.destroy_all
Pet.destroy_all
Vet.destroy_all
Owner.destroy_all

# ------------------------------------------------------------
# OWNERS
# ------------------------------------------------------------
puts "Creando dueños..."

owner1 = Owner.create!(
  first_name: "Camila",
  last_name:  "Fernández",
  email:      "camila.fernandez@example.cl",
  phone:      "+56 9 8123 4567",
  address:    "Av. Las Condes 1234, Las Condes, Santiago"
)

owner2 = Owner.create!(
  first_name: "Diego",
  last_name:  "Martínez",
  email:      "diego.martinez@example.cl",
  phone:      "+56 9 7654 3210",
  address:    "Av. Apoquindo 5678, Las Condes, Santiago"
)

owner3 = Owner.create!(
  first_name: "Valentina",
  last_name:  "Soto",
  email:      "valentina.soto@example.cl",
  phone:      "+56 9 9876 5432",
  address:    "Av. Vitacura 9012, Vitacura, Santiago"
)

# ------------------------------------------------------------
# PETS
# ------------------------------------------------------------
puts "Creando mascotas..."

pet1 = owner1.pets.create!(
  name:          "Toby",
  species:       "Dog",
  breed:         "Golden Retriever",
  date_of_birth: Date.new(2020, 5, 14),
  weight:        28.5
)

pet2 = owner1.pets.create!(
  name:          "Luna",
  species:       "Cat",
  breed:         "Siamese",
  date_of_birth: Date.new(2021, 9, 3),
  weight:        4.2
)

pet3 = owner2.pets.create!(
  name:          "Rocky",
  species:       "Dog",
  breed:         "French Bulldog",
  date_of_birth: Date.new(2019, 2, 22),
  weight:        12.8
)

pet4 = owner2.pets.create!(
  name:          "Coco",
  species:       "Rabbit",
  breed:         "Holland Lop",
  date_of_birth: Date.new(2022, 7, 10),
  weight:        1.6
)

pet5 = owner3.pets.create!(
  name:          "Mishi",
  species:       "Cat",
  breed:         "Persian",
  date_of_birth: Date.new(2018, 11, 30),
  weight:        5.1
)

# ------------------------------------------------------------
# VETS
# ------------------------------------------------------------
puts "Creando veterinarios..."

vet1 = Vet.create!(
  first_name:     "Andrés",
  last_name:      "Rojas",
  email:          "andres.rojas@vetclinic.cl",
  phone:          "+56 2 2345 6789",
  specialization: "General Practice"
)

vet2 = Vet.create!(
  first_name:     "Francisca",
  last_name:      "Pérez",
  email:          "francisca.perez@vetclinic.cl",
  phone:          "+56 2 2987 6543",
  specialization: "Surgery"
)

vet3 = Vet.create!(
  first_name:     "Matías",
  last_name:      "Gallardo",
  email:          "matias.gallardo@vetclinic.cl",
  phone:          "+56 2 2456 7890",
  specialization: "Dermatology"
)

# ------------------------------------------------------------
# APPOINTMENTS
# Status: 0=scheduled, 1=in_progress, 2=completed, 3=cancelled
# ------------------------------------------------------------
puts "Creando citas..."

appt1 = Appointment.create!(
  pet: pet1, vet: vet1,
  date: DateTime.new(2026, 3, 15, 10, 0),
  reason: "Vacunación anual y control general",
  status: 2
)

appt2 = Appointment.create!(
  pet: pet3, vet: vet2,
  date: DateTime.new(2026, 3, 22, 9, 30),
  reason: "Cirugía de extracción de cuerpo extraño",
  status: 2
)

appt3 = Appointment.create!(
  pet: pet5, vet: vet3,
  date: DateTime.new(2026, 4, 9, 11, 0),
  reason: "Dermatitis recurrente y caída de pelo",
  status: 1
)

appt4 = Appointment.create!(
  pet: pet2, vet: vet1,
  date: DateTime.new(2026, 4, 18, 16, 30),
  reason: "Control de peso y desparasitación",
  status: 0
)

appt5 = Appointment.create!(
  pet: pet4, vet: vet1,
  date: DateTime.new(2026, 4, 5, 12, 0),
  reason: "Chequeo general",
  status: 3
)

appt6 = Appointment.create!(
  pet: pet1, vet: vet1,
  date: DateTime.new(2026, 3, 29, 10, 30),
  reason: "Control post-vacunación",
  status: 2
)

# ------------------------------------------------------------
# TREATMENTS
# ------------------------------------------------------------
puts "Creando tratamientos..."

appt1.treatments.create!(
  name: "Vacuna séxtuple canina",
  medication: "Nobivac DHPPi+L",
  dosage: "1 ml subcutáneo",
  notes: "Aplicación sin reacciones adversas. Próximo refuerzo en 12 meses.",
  administered_at: DateTime.new(2026, 3, 15, 10, 15)
)

appt1.treatments.create!(
  name: "Antiparasitario interno",
  medication: "Drontal Plus",
  dosage: "1 comprimido por cada 10 kg",
  notes: "Administrado vía oral. Repetir en 3 meses.",
  administered_at: DateTime.new(2026, 3, 15, 10, 25)
)

appt2.treatments.create!(
  name: "Anestesia general",
  medication: "Propofol + Isoflurano",
  dosage: "4 mg/kg inducción",
  notes: "Mantención estable durante toda la cirugía. Recuperación sin incidentes.",
  administered_at: DateTime.new(2026, 3, 22, 9, 45)
)

appt2.treatments.create!(
  name: "Antibiótico postoperatorio",
  medication: "Amoxicilina + Ácido clavulánico",
  dosage: "12.5 mg/kg cada 12 horas por 7 días",
  notes: "Iniciar al día siguiente. Control en 10 días para retiro de puntos.",
  administered_at: DateTime.new(2026, 3, 22, 11, 30)
)

appt3.treatments.create!(
  name: "Tratamiento tópico antifúngico",
  medication: "Ketoconazol shampoo 2%",
  dosage: "Aplicar 2 veces por semana",
  notes: "Dejar actuar 10 minutos antes de enjuagar. Evaluar respuesta en 3 semanas.",
  administered_at: DateTime.new(2026, 4, 9, 11, 20)
)

appt6.treatments.create!(
  name: "Suplemento vitamínico",
  medication: "Vitam Pet",
  dosage: "5 ml diarios por 30 días",
  notes: "Refuerzo inmunológico tras vacunación.",
  administered_at: DateTime.new(2026, 3, 29, 10, 45)
)

# ------------------------------------------------------------
# Resumen
# ------------------------------------------------------------
puts ""
puts "============================================"
puts "Seed completado con éxito:"
puts "  Owners:       #{Owner.count}"
puts "  Pets:         #{Pet.count}"
puts "  Vets:         #{Vet.count}"
puts "  Appointments: #{Appointment.count}"
puts "  Treatments:   #{Treatment.count}"
puts "============================================"