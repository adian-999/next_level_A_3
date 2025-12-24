🚗 Vehicle Rental Management System
Project Overview

This project is a Vehicle Rental Management System built using PostgreSQL and designed for managing users, vehicles, and bookings.
It allows admin and customers to manage and view rental operations efficiently. The system demonstrates proper database design, relationships, and queries.

Features
1️⃣ Users

Stores information of all users including:

role (Admin / Customer)

name, email, password, phone number

Each email is unique to prevent duplicate accounts.

Role-based access is implemented.

2️⃣ Vehicles

Stores information of all vehicles including:

name, type (car/bike/truck), model

registration_number (unique)

rental_price_per_day

availability_status (available / rented / maintenance)

3️⃣ Bookings

Stores information of all bookings including:

user_id (linked to Users table)

vehicle_id (linked to Vehicles table)

start_date, end_date of rental

booking_status (pending / confirmed / completed / cancelled)

total_cost of booking

created_at timestamp

Database Relationships (ERD)

Users (1) → (Many) Bookings

Vehicles (1) → (Many) Bookings

Foreign Key Constraints ensure data integrity:

user_id → Users.id

vehicle_id → Vehicles.id

Sample Queries Implemented

JOIN – Retrieve bookings with customer name and vehicle name.

EXISTS / NOT EXISTS – Find vehicles that have never been booked.

WHERE – Retrieve all available vehicles of a specific type (e.g., cars).

GROUP BY + HAVING – Find vehicles with more than 2 bookings.



#Technologies Used

Database: PostgreSQL

Client: Beekeeper Studio

Query Language: SQL
