# Hotel Reservation System (SQL)

## Project Overview

This project is a hotel reservation database that I created using MySQL Workbench 8.0.

The database keeps information about the hotel guests, rooms, room types, bookings, extra services, and payments.

The aim of this project is to create a hotel reservation database using MySQL Workbench 8.0 as part of my B103 Databases and Big Data course. I created different tables to store data about guests, rooms, bookings, extra services, and payments. I used primary keys, foreign keys, and constraints such as CHECK to connect the tables and keep the data organized and easily manageable.

## Project Files

- **schema.sql** - Creates the database, tables, relationships, constraints, and indexes.
- **data.sql** - Contains example data for testing the database.
- **queries.sql** - Contains SQL queries for inserting, retrieving, updating, and deleting records, along with JOINs and aggregation functions.
- **hotel-management-erd-database.png** - The entity relationship diagram ERD.

## Database Structure

The database contains seven tables:

1. **Guests:** Stores guest names, email addresses, phone numbers, and countries.
2. **Room Types:** Stores room categories, capacities, and prices per night.
3. **Rooms:** Stores room numbers, floors, room types, and room statuses.
4. **Bookings:** Stores reservation details, including guests, rooms, dates, and booking statuses.
5. **Services:** Stores extra hotel services, such as breakfast, airport transfer, and spa access.
6. **Booking Services:** Connects bookings with the extra services selected by guests and records their quantities.
7. **Payments:** Stores payment amounts, methods, and dates for each booking.

## ER Diagram

The Entity Relationship Diagram (ERD) shows how the seven tables are connected using primary and foreign keys.

![Hotel ER Diagram](hotel-management-erd-database.png)

## Database Design

I created seven tables to store and manage the hotels information. I used primary and foreign keys to connect the tables and constraints to prevent invalid data.

- **Normalization:** I separated room types from rooms to avoid repeating prices and capacities. I also used `booking_services` to connect bookings with extra services.
- **Primary Keys:** Each table has a primary key to identify its records. The `booking_services` table uses a combined primary key.
- **Foreign Keys:** Six foreign keys were used to connect tables, such as guests, rooms, and bookings.
- **Constraints:** NOT NULL, UNIQUE, DEFAULT, and CHECK were used to keep the data valid.
- **Indexes:** Indexes were added for booking dates, booking status, and guest last names to improve search performance.

## SQL Queries

I created 16 SQL queries to demonstrate different operations:

- **INSERT, SELECT, UPDATE, DELETE:** Adding, viewing, changing, and removing records.
- **JOIN:** Retrieving information from related tables.
- **GROUP BY, SUM, COUNT, HAVING:** Grouping data, calculating totals etc.
- **Subqueries:** Checking room availability based on existing bookings.

## Constraint Testing

I tested the CHECK constraint by trying to insert a booking where the check-out date was earlier than the check-in date.

MySQL rejected the query with the following error:

```text
Error Code: 3819. Check constraint 'bookings_chk_2' is violated.
```

This confirmed that the database prevents invalid booking dates from being stored.

### Constraint Test Screenshot

![Constraint Test](constraint-test-MYSQL.png)

## Author

Created by Abdul Wahaj Mohsin for the B103 Databases and Big Data module.
