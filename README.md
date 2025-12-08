# 📅 Schedule API

A clean and modern Ruby on Rails API for managing appointments.  
Built as a backend portfolio project demonstrating real engineering skills, structure, and production-ready API design.

---

## 🚀 Features

- ✔️ Full CRUD for appointments  
- ✔️ PostgreSQL relational database  
- ✔️ Model validations & custom error handling  
- ✔️ Custom endpoint: `/appointments/upcoming`  
- ✔️ Seeded test data  
- ✔️ Clean JSON responses  
- ✔️ API-only Rails setup (fast & lightweight)  
- ✔️ Ready for integration with React / Next.js  
- ✔️ Deployable to Render, Railway, Fly.io, etc.  

---

## 🛠️ Tech Stack

- Ruby: 3.3.0  
- Rails: 7.1.x (API mode)  
- Database: PostgreSQL  
- Environment: WSL2 (Ubuntu)  
- Package Manager: Bundler  

---

## 📌 API Endpoints

### GET /appointments  
Returns all appointments.

---

### GET /appointments/:id  
Returns one appointment.

---

### POST /appointments 
Creates a new appointment.

#### Example request:
```json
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
```

---

### PATCH /appointments/:id
Updates an appointment.

---

### DELETE /appointments/:id
Deletes an appointment.

---

## ⭐ Custom (Senior-Level) Endpoint

### GET /appointments/upcoming

Returns only future appointments, sorted soonest → latest.

Built using:

- Custom ActiveRecord query  
- Time-based filtering  
- Collection routing in Rails  

---

## 🧪 Running the Project Locally

### 1️⃣ Clone the repository
```bash
git clone https://github.com/fletakurtaj/schedule-api.git
cd schedule-api
```

### 2️⃣ Install dependencies
```bash
bundle install
```

### 3️⃣ Set up the database
```bash
rails db:create db:migrate db:seed
```

### 4️⃣ Run the server
```bash
rails server
```

Your API will now be available at:

👉 http://localhost:3000

---

## 👤 Author

Fleta Kurtaj
Backend Engineer (Ruby on Rails)  
GitHub: https://github.com/fletakurtaj
