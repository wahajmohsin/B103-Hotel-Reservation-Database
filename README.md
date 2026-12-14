# Hotel Reservation System (SQL)

## Project Overview

This project is a hotel reservation database that I created using MySQL Workbench 8.0.

The database keeps information about the hotel guests, rooms, room types, bookings, extra services, and payments.

The aim of this project is to create a hotel reservation database using MySQL Workbench 8.0 as part of my B103 Databases and Big Data course. I created different tables to store data about guests, rooms, bookings, extra services, and payments. I used primary keys, foreign keys, and constraints such as CHECK to connect the tables and keep the data organized and easily manageable.

## Project Files

- **schema.sql** - Creates the database, tables, relationships, constraints, and indexes.
- **data.sql** - Contains example data for testing the database.
- **queries.sql** - Contains SQL queries for inserting, retrieving, updating, and deleting records, along with JOINs and aggregation functions.
- **hotel-management-erd-database.png** - Shows the database structure and relationships between tables.
- **constraint-test.png** - Shows how MySQL rejects an invalid booking date.

## How to Run the Project

1. Open MySQL Workbench 8.0 and connect to your MySQL server.
2. Open `schema.sql` and execute it using the lightning bolt button.
3. Open `data.sql` and execute it to insert the sample records.
4. Open `queries.sql` and run the queries individually using `Ctrl + Enter`.

The files should be executed in this order because the tables must be created before inserting or retrieving data.

## Database Structure

The database contains seven tables:

1. **Guests:** Stores guest names, email addresses, phone numbers, and countries.
2. 
