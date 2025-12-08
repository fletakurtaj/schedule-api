Appointment.destroy_all

Appointment.create!(
  title: "Dentist Checkup",
  client_name: "Ardian Berisha",
  client_email: "ardian@example.com",
  notes: "Regular cleaning and x-ray",
  starts_at: Time.current + 2.days,
  ends_at: Time.current + 2.days + 1.hour,
  status: "confirmed"
)

Appointment.create!(
  title: "Meeting with CEO",
  client_name: "Fleta Kurtaj",
  client_email: "fleta@example.com",
  notes: "Discuss marketing plan",
  starts_at: Time.current + 1.day,
  ends_at: Time.current + 1.day + 30.minutes,
  status: "pending"
)

Appointment.create!(
  title: "Gym Session",
  client_name: "Genc Gashi",
  client_email: "genc@example.com",
  notes: "Leg day 💪",
  starts_at: Time.current + 3.days,
  ends_at: Time.current + 3.days + 1.hour,
  status: "cancelled"
)
