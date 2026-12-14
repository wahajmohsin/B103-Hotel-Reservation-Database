-- Hotel Reservation System Database Schema (MySQL Workbench 8.0)

-- Create and select the hotel database
CREATE DATABASE hotel_db;
USE hotel_db;

-- 1. Guests table: stores personal and contact information for each guest.
CREATE TABLE guests (
    guest_id   INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50)  NOT NULL,
    last_name  VARCHAR(50)  NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    phone      VARCHAR(30),
    country    VARCHAR(50)
);

-- 2. Room types table: stores room categories, capacity, and prices.
-- This follows normalization by storing prices and capacity once for each room type.
CREATE TABLE room_types (
    room_type_id    INT AUTO_INCREMENT PRIMARY KEY,
    type_name       VARCHAR(30) NOT NULL UNIQUE,
    capacity        INT NOT NULL CHECK (capacity > 0),
    price_per_night DECIMAL(8,2) NOT NULL CHECK (price_per_night > 0)
);

-- 3. Rooms table: stores individual rooms and connects each room to its room type using a foreign key.
CREATE TABLE rooms (
    room_id      INT AUTO_INCREMENT PRIMARY KEY,
    room_number  VARCHAR(10) NOT NULL UNIQUE,
    floor_no     INT NOT NULL,
    room_type_id INT NOT NULL,
    status       VARCHAR(20) NOT NULL DEFAULT 'available',
    FOREIGN KEY (room_type_id) REFERENCES room_types(room_type_id)
);

-- 4. Bookings table: connects guests with rooms and stores reservation details.
-- The CHECK constraint ensures the check-out date is after the check-in date.
CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    guest_id   INT NOT NULL,
    room_id    INT NOT NULL,
    check_in   DATE NOT NULL,
    check_out  DATE NOT NULL,
    num_guests INT NOT NULL CHECK (num_guests > 0),
    status     VARCHAR(20) NOT NULL DEFAULT 'confirmed',
    CHECK (check_out > check_in),
    FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
    FOREIGN KEY (room_id)  REFERENCES rooms(room_id)
);

-- 5. Services table: stores additional hotel services and their prices.
CREATE TABLE services (
    service_id   INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(50) NOT NULL UNIQUE,
    price        DECIMAL(6,2) NOT NULL CHECK (price >= 0)
);

-- 6. Booking services table: connects bookings with additional services.
-- This creates a many-to-many relationship because one booking can have multiple services and the same service can be used by multiple bookings.
CREATE TABLE booking_services (
    booking_id INT NOT NULL,
    service_id INT NOT NULL,
    quantity   INT NOT NULL DEFAULT 1 CHECK (quantity > 0),
    PRIMARY KEY (booking_id, service_id),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (service_id) REFERENCES services(service_id)
);

-- 7. Payments table: stores payment details and links each payment to a booking.
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    amount     DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    method     VARCHAR(20) NOT NULL,
    paid_on    DATE NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);

-- Indexes: help improve the speed of searches using booking dates, booking status, and guest last names. 
CREATE INDEX idx_bookings_dates  ON bookings(check_in, check_out);
CREATE INDEX idx_bookings_status ON bookings(status);
CREATE INDEX idx_guests_lastname ON guests(last_name);
