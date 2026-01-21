# Secure-CRUD Backend (Node.js + MongoDB + Docker)

This repository contains the **backend API** for a Secure CRUD system built with **Node.js, Express, and MongoDB**, deployed using **Docker, Docker Compose, and Nginx**.

The project demonstrates a **production-style multi-container setup** where:

* The application and database run in private containers
* Nginx acts as a reverse proxy
* The system is started using automation

---

## 🏗️ Architecture Overview

```
Client (Browser / Postman)
        |
        v
     Nginx (Port 80)
        |
        v
   Node.js App (Port 5000)
        |
        v
     MongoDB
```

* Only **Nginx** is exposed to the host machine
* App and Database are isolated inside a private Docker network
* MongoDB data is persisted using Docker volumes

---

## 🚀 Running the Application Locally (Docker)

### Prerequisites

* Docker
* Docker Compose

---

### 1️⃣ Clone the repository

```bash
git clone https://github.com/<your-username>/secure-crud.git
cd secure-crud
```

---

### 2️⃣ Create `.env` file

Create a `.env` file in the project root:

```env
PORT=5000
MONGO_URI=mongodb://mongo:27017/securecrud
```

> ⚠️ **Important:**
> `mongo` is the MongoDB service name defined in `docker-compose.yml`.
> Do **NOT** use `localhost` for MongoDB when running in Docker.

---

### 3️⃣ Build and start containers

```bash
docker-compose up --build
```

Or run in detached mode:

```bash
docker-compose up --build -d
```

---

### 4️⃣ Health check

Open in browser or Postman:

```
http://localhost/health
```

Expected response:

```json
{
  "success": true,
  "message": "Server is running"
}
```

✅ If this works, the system is running correctly.

---

## 🔌 Base API URL

```
http://localhost/api/v1
```

> All API requests must go through **Nginx (port 80)**.

---

# HRMS Lite Backend API Documentation

Complete API documentation for **HRMS Lite Backend – Employee and Attendance Management System**.

---

## Response Format

### Success Response

```json
{
  "success": true,
  "message": "Success message",
  "data": { }
}
```

### Error Response

```json
{
  "success": false,
  "message": "Error message",
  "errors": [ ]
}
```

---

## Status Codes

* `200` – Success
* `201` – Created
* `400` – Bad Request
* `404` – Not Found
* `409` – Conflict
* `500` – Internal Server Error

---

## Employee Management APIs

### Create Employee

**POST** `/employees`

### Get All Employees

**GET** `/employees`

### Delete Employee

**DELETE** `/employees/:id`

---

## Attendance Management APIs

### Mark Attendance

**POST** `/attendance`

### Get Attendance by Employee

**GET** `/attendance/:employeeId`

### Get Attendance by Date

**GET** `/attendance?date=YYYY-MM-DD`

---

## Health Check Endpoint

```
GET /health
```

Used by Docker and deployment scripts to verify application status.

---

## 🐳 Docker & DevOps Notes

* App runs as a **non-root user**
* Uses **Alpine-based images**
* MongoDB data is persistent via Docker volumes
* Nginx is the **only exposed service**
* Suitable for CI/CD and production-style deployment

---

## 📌 Summary

* Backend: Node.js + Express
* Database: MongoDB
* Reverse Proxy: Nginx
* Containerization: Docker & Docker Compose
* Purpose: Secure, production-like CRUD backend system