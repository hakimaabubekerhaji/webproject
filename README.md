☕ Autumn Café – Full-Stack Café Web Application

Autumn Café is a full-stack café web application developed as a final project for the Web Design and Programming course. The project demonstrates the integration of a modern React frontend with a Spring Boot backend and a PostgreSQL database.

📌 Project Overview

Autumn Café allows users to browse café products dynamically fetched from a database, view detailed product information, add products to a shopping cart, manage item quantities, and proceed to checkout through a simulated payment process. The application focuses on clean UI design, responsive layout, and proper frontend–backend communication using RESTful APIs.

🛠 Technologies Used

Frontend

React.js (Functional Components)

JavaScript (ES6)

Material UI (MUI)

React Router

Axios

Backend

Spring Boot

Java

Spring Data JPA

Database

PostgreSQL

SQL (DDL & DML)

Tools

Visual Studio Code

IntelliJ IDEA

pgAdmin 4

GitHub
🚀 How to Run the Project
1️⃣ Database Setup (PostgreSQL)

Open pgAdmin

Create a database (e.g. ecommdb)

Open Query Tool

Run the SQL file:
database/autumn_cafe.sql

This will create the tables and insert sample café product data.

2️⃣ Backend (Spring Boot)

Open the backend folder in IntelliJ IDEA

Configure PostgreSQL credentials in application.properties

Run EcommApplication.java

Backend will start at:
http://localhost:8080

3️⃣ Frontend (React)

Open the frontend folder in VS Code

Install dependencies:
npm install

Start the application:
npm start

Frontend will run at:
http://localhost:3000

🔗 API Endpoints

GET /api/products – Retrieve all products
GET /api/products/top – Retrieve featured products
GET /api/products/{id} – Retrieve a product by ID

✨ Key Features

Dynamic product loading from backend

Best-seller products section

Category-based filtering

Shopping cart with quantity management

Checkout simulation

Responsive and modern café-themed UI

RESTful API integration

🎓 Course Information

Course: Web Design and Programming
Project Type: Individual
Student Name: Hakima Haji
Student ID: 23040102085

📌 Notes

This project is developed for educational purposes only.

Payment functionality is simulated.

All product data is stored in PostgreSQL and fetched dynamically.

✅ License

This project is created for academic use only.