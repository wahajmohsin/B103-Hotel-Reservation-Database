-- Sample data for the Hotel Reservation System
-- This file adds example data to test the database and SQL queries.

USE hotel_db;

-- Room types with different capacities and prices per night.
INSERT INTO room_types (type_name, capacity, price_per_night) VALUES
 ('Single', 1, 60.00),
 ('Double', 2, 99.99),
 ('Twin', 2, 100.00),
 ('Family', 4, 190.00),
 ('Suite', 3, 300.00);

-- Six hotel rooms with their floor, room type, and current status.
INSERT INTO rooms (room_number, floor_no, room_type_id, status) VALUES
 ('101', 1, 1, 'available'),
 ('102', 1, 2, 'available'),
 ('201', 2, 3, 'available'),
 ('202', 2, 4, 'available'),
 ('301', 3, 5, 'available'),
 ('302', 3, 5, 'maintenance');

-- example guests with their names and contact details.
INSERT INTO guests (first_name, last_name, email, phone, country) VALUES
 ('Emma', 'Watson', 'emma.a@mail.example', '+1-555-0101', 'UK'),
 ('Liam', 'Payne', 'liam.b@mail.example', '+33-33-5656', 'France'),
 ('Sofia', 'Rose', 'sofia.c@mail.example', '+39-66-5555', 'Italy'),
 ('Schmidt', 'Muller', 'schmidt.d@mail.example', '+49-67-7770', 'Germany'),
 ('Olive', 'Rodrygo', 'olive.e@mail.example', '+44-20-5888', 'UK'),
 ('Cristiano', 'Ronaldo', 'Cristiano.f@mail.example', '+49-89-9999', 'Germany');

-- Eight different example bookings with different dates and status.
INSERT INTO bookings (guest_id, room_id, check_in, check_out, num_guests, status) VALUES
 (1, 1, '2026-11-01', '2026-11-04', 1, 'checked_out'),
 (2, 2, '2026-11-05', '2026-11-09', 2, 'checked_out'),
 (3, 5, '2026-11-10', '2026-11-14', 2, 'checked_out'),
 (4, 4, '2026-11-15', '2026-11-18', 4, 'checked_out'),
 (5, 3, '2026-12-10', '2026-12-15', 2, 'checked_in'),
 (6, 2, '2026-12-11', '2026-12-16', 2, 'checked_in'),
 (1, 4, '2026-12-20', '2026-12-24', 2, 'confirmed'),
 (2, 1, '2026-12-01', '2026-12-03', 1, 'cancelled');

-- Extra services offered by the hotel and their prices.
INSERT INTO services (service_name, price) VALUES
 ('Breakfast', 12.50),
 ('Airport Transfer', 45.00),
 ('Spa Access', 30.00);

-- Connects bookings to the extra services selected by guests.
-- The quantity shows how many times each service was given to a booking. Example: Booking 1 includes breakfast 3 times. and Booking 2 has it 4 times.
INSERT INTO booking_services (booking_id, service_id, quantity) VALUES
 (1, 1, 3),
 (2, 1, 4),
 (3, 3, 2),
 (4, 2, 1),
 (5, 1, 2);

-- Sample of payments showing the booking, amount, payment method and date.
INSERT INTO payments (booking_id, amount, method, paid_on) VALUES
 (1, 180.00, 'card', '2026-11-04'),
 (2, 400.00, 'card', '2026-11-09'),
 (3, 1200.00, 'bank_transfer', '2026-11-14'),
 (4, 570.00, 'cash', '2026-11-18'),
 (5, 200.00, 'card', '2026-12-10'),
 (6, 150.00, 'cash', '2026-12-11');
