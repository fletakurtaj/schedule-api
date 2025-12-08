📅 Schedule API

A clean and modern Ruby on Rails API for managing appointments.
Built as a backend portfolio project demonstrating real engineering skills, structure, and production-style API design.

🚀 Features

✔️ Full CRUD for appointments

✔️ PostgreSQL relational database

✔️ Model validations & custom error handling

✔️ Custom endpoint: /appointments/upcoming

✔️ Seeded test data for easy evaluation

✔️ Clean JSON responses

✔️ API-only Rails setup (fast, lightweight)

✔️ Ready for integration with React / Next.js

✔️ Easy to deploy to Render, Railway, Fly.io, or Heroku alternatives

🛠️ Tech Stack

Ruby: 3.3.0

Rails: 7.1.x (API mode)

Database: PostgreSQL

Environment: WSL2 (Ubuntu) on Windows

Package Manager: Bundler

📌 API Endpoints
GET /appointments

Returns all appointments.

GET /appointments/:id

Returns a specific appointment.

POST /appointments

Creates a new appointment.

Example request:
{
  "appointment": {
    "title": "Haircut",
    "client_name": "Genc Gashi",
    "client_email": "genc@example.com",
    "starts_at": "2025-12-12T10:00:00Z",
    "ends_at": "2025-12-12T11:00:00Z",
    "status": "pending",
    "notes": "Fresh fade"
  }
}

PATCH /appointments/:id

Updates an appointment.

DELETE /appointments/:id

Deletes an appointment.

⭐ Custom (Senior-Level) Endpoint
GET /appointments/upcoming

Returns only future appointments sorted from soonest to latest.

This is implemented using:

Custom ActiveRecord query (where("starts_at > ?", Time.current))

Ordering by starts_at

Collection routing in Rails

🧪 Running the Project Locally

Clone the repository:

git clone https://github.com/fletakurtaj/schedule-api.git
cd schedule-api


Install dependencies:

bundle install


Set up the database:

rails db:create db:migrate db:seed


Run the server:

rails server


Your API will now be available at:

http://localhost:3000

👤 Author

Fleta Kurtaj
Backend Engineer (Ruby on Rails)
GitHub: https://github.com/fletakurtaj
