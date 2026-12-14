-- Hotel Reservation System: SQL Queries
--------------------------------------------------------------------------
-- INSERT: Adding new records
--------------------------------------------------------------------------
-- Q1. Add a new guest to the database.
INSERT INTO guests (first_name, last_name, email, phone, country)
VALUES ('Chloe', 'Martin', 'chloe.m@mail.example', '+33-4-5550', 'France');

-- Q2. Create a booking for the new guest (Chloe) in a Suite room.
INSERT INTO bookings (guest_id, room_id, check_in, check_out, num_guests)
VALUES (7, 5, '2027-01-10', '2027-01-13', 3);

--------------------------------------------------------------------------
-- SELECT: Retrieving information
--------------------------------------------------------------------------

-- Q3. Show all rooms with their room types and prices using JOIN.
SELECT rooms.room_number, room_types.type_name, room_types.price_per_night
FROM rooms
JOIN room_types ON rooms.room_type_id = room_types.room_type_id
ORDER BY rooms.room_number;

-- Q4. Find guests who are checked in, along with their room numbers and check-out dates.
SELECT guests.first_name, guests.last_name, rooms.room_number, bookings.check_out
FROM bookings
JOIN guests ON bookings.guest_id = guests.guest_id
JOIN rooms ON bookings.room_id = rooms.room_id
WHERE bookings.status = 'checked_in';

-- Q5. Find guests who are from Germany.
SELECT first_name, last_name, email
FROM guests
WHERE country = 'Germany';

-- Q6. Find rooms available between 20 and 24 December 2026.
-- Excludes rooms under maintenance and rooms with overlapping bookings.
SELECT room_number
FROM rooms
WHERE status = 'available'
 AND room_id NOT IN (
 SELECT room_id
 FROM bookings
 WHERE status <> 'cancelled'
 AND check_in < '2026-12-24'
 AND check_out > '2026-12-20');

--------------------------------------------------------------------------
-- UPDATE: Changing existing records
--------------------------------------------------------------------------

-- Q7. Change booking 7 from confirmed to checked_in.
UPDATE bookings
SET status = 'checked_in'
WHERE booking_id = 7;

-- Q8. Mark room 101 as under maintenance.
UPDATE rooms
SET status = 'maintenance'
WHERE room_id = 1;

-- Q9. Increase the price of Suite rooms by 10%.
UPDATE room_types
SET price_per_night = price_per_night * 1.10
WHERE room_type_id = 5;

--------------------------------------------------------------------------
-- DELETE: Removing records
--------------------------------------------------------------------------

-- Q10. Delete booking 8 because it was cancelled.
DELETE FROM bookings
WHERE booking_id = 8;

--------------------------------------------------------------------------
-- AGGREGATION: Counting and calculating totals
--------------------------------------------------------------------------

-- Q11. Count how many bookings belong to each status.
SELECT status, COUNT(*) AS number_of_bookings
FROM bookings
GROUP BY status;

-- Q12. Calculate the total payments received through each payment method.
SELECT method, SUM(amount) AS total_received
FROM payments
GROUP BY method;

-- Q13. Show payment methods where the total received is more than 750.
SELECT method, SUM(amount) AS total_received
FROM payments
GROUP BY method
HAVING SUM(amount) > 750;

-- Q14. Count how many rooms belong to each room type.
SELECT room_types.type_name, COUNT(rooms.room_id) AS number_of_rooms
FROM room_types
JOIN rooms ON rooms.room_type_id = room_types.room_type_id
GROUP BY room_types.type_name;

-- Q15. Calculate the total amount paid by each guest, starting with the highest.
SELECT guests.first_name, guests.last_name, SUM(payments.amount) AS total_paid
FROM guests
JOIN bookings ON bookings.guest_id = guests.guest_id
JOIN payments ON payments.booking_id = bookings.booking_id
GROUP BY guests.guest_id, guests.first_name, guests.last_name
ORDER BY total_paid DESC;

-- Q16. Calculate the total cost of extra services added to each booking.
SELECT booking_services.booking_id,
 SUM(booking_services.quantity * services.price) AS services_total
FROM booking_services
JOIN services ON booking_services.service_id = services.service_id
GROUP BY booking_services.booking_id;

--------------------------------------------------------------------------
-- CONSTRAINT TEST: Checking data validation
--------------------------------------------------------------------------

-- This example tests the CHECK constraint on booking dates.
-- The check-out date is earlier than the check-in date, so MySQL should reject it.
-- Remove the comment marks to test it.

INSERT INTO bookings (guest_id, room_id, check_in, check_out, num_guests)
VALUES (1, 1, '2027-02-10', '2027-02-05', 1);

-- This entry gives us:
-- Error Code: 3819. Check constraint 'bookings_chk_2' is violated.
-- This confirms that the database prevents invalid booking dates.
