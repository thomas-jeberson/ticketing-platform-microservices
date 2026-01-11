-- src/main/resources/data/test-data.sql
-- Test data for Ticketing System
-- This file should be run manually, NOT by Flyway

USE ticketing;

-- Clear existing test data (optional - be careful!)
--DELETE FROM order;
--DELETE FROM event;
--DELETE FROM venue;
--DELETE FROM customer;

-- 1. Populate venue table
INSERT INTO venue (name, address, total_capacity) VALUES
('Madison Square Garden', '4 Pennsylvania Plaza, New York, NY 10001', 20000),
('Wembley Stadium', 'London HA9 0WS, United Kingdom', 90000),
('Sydney Opera House', 'Bennelong Point, Sydney NSW 2000, Australia', 5738),
('Red Rocks Amphitheatre', '18300 W Alameda Pkwy, Morrison, CO 80465', 9525),
('Royal Albert Hall', 'Kensington Gore, South Kensington, London SW7 2AP', 5272);

-- 2. Populate event table
INSERT INTO event (name, venue_id, total_capacity, left_capacity, ticket_price) VALUES
('Coldplay: Music of the Spheres World Tour', 1, 18000, 18000, 125.00),
('Taylor Swift: The Eras Tour', 2, 85000, 85000, 199.99),
('The Phantom of the Opera', 3, 1500, 1500, 89.50),
('Kendrick Lamar: The Big Steppers Tour', 4, 9000, 9000, 75.00),
('BBC Proms: Beethoven Symphony No. 9', 5, 5000, 5000, 45.00),
('Ed Sheeran: Mathematics Tour', 1, 15000, 15000, 85.00),
('Hamilton Musical', 3, 1200, 1200, 150.00),
('U2: Las Vegas Residency', 4, 8000, 8000, 250.00);

-- 3. Populate customer table
INSERT INTO customer (name, email, address) VALUES
('John Smith', 'john.smith@email.com', '123 Main Street, New York, NY 10001'),
('Emma Johnson', 'emma.j@email.com', '456 Oak Avenue, Los Angeles, CA 90001'),
('Michael Brown', 'm.brown@email.com', '789 Pine Road, Chicago, IL 60601'),
('Sarah Davis', 'sarah.davis@email.com', '321 Elm Street, Houston, TX 77001'),
('David Wilson', 'dwilson@email.com', '654 Maple Drive, Phoenix, AZ 85001');

-- 4. Show summary
SELECT '=== TEST DATA LOADED ===' AS message;
SELECT 'Venues: ' AS table_name, COUNT(*) AS count FROM venue
UNION ALL
SELECT 'Events: ', COUNT(*) FROM event
UNION ALL
SELECT 'Customers: ', COUNT(*) FROM customer
UNION ALL
SELECT 'Orders: ', COUNT(*) FROM `order`;