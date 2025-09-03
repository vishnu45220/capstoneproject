-- Bus Ticket Reservation Management System Database
-- MySQL 8.0 Database Schema

-- Create database
CREATE DATABASE IF NOT EXISTS bus_ticket_db;
USE bus_ticket_db;

-- Drop tables if they exist (for clean initialization)
DROP TABLE IF EXISTS tickets;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS booking_seats;
DROP TABLE IF EXISTS seats;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS trips;
DROP TABLE IF EXISTS routes;
DROP TABLE IF EXISTS buses;
DROP TABLE IF EXISTS users;

-- Create users table
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('ADMIN', 'CUSTOMER') NOT NULL DEFAULT 'CUSTOMER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

-- Create buses table
CREATE TABLE buses (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    bus_number VARCHAR(20) UNIQUE NOT NULL,
    bus_type ENUM('AC_SLEEPER', 'NON_AC_SLEEPER', 'AC_SEATER', 'NON_AC_SEATER', 'LUXURY') NOT NULL,
    operator_name VARCHAR(100) NOT NULL,
    total_seats INT NOT NULL,
    seat_layout TEXT,
    amenities TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create routes table
CREATE TABLE routes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    source VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    distance DOUBLE NOT NULL,
    duration INT NOT NULL,
    route_code VARCHAR(20) UNIQUE,
    stops TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create trips table
CREATE TABLE trips (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    bus_id BIGINT NOT NULL,
    route_id BIGINT NOT NULL,
    trip_date DATE NOT NULL,
    departure_time TIME NOT NULL,
    arrival_time TIME NOT NULL,
    fare DECIMAL(10,2) NOT NULL,
    available_seats INT,
    trip_status ENUM('SCHEDULED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED', 'DELAYED') DEFAULT 'SCHEDULED',
    trip_code VARCHAR(50) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (bus_id) REFERENCES buses(id),
    FOREIGN KEY (route_id) REFERENCES routes(id)
);

-- Create seats table
CREATE TABLE seats (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    trip_id BIGINT NOT NULL,
    seat_number INT NOT NULL,
    seat_type ENUM('WINDOW', 'AISLE', 'MIDDLE', 'LOWER_BERTH', 'UPPER_BERTH', 'SIDE_LOWER', 'SIDE_UPPER') DEFAULT 'WINDOW',
    seat_status ENUM('AVAILABLE', 'BOOKED', 'HOLD', 'MAINTENANCE', 'RESERVED') DEFAULT 'AVAILABLE',
    is_booked BOOLEAN DEFAULT FALSE,
    is_hold BOOLEAN DEFAULT FALSE,
    hold_expiry TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (trip_id) REFERENCES trips(id)
);

-- Create bookings table
CREATE TABLE bookings (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    trip_id BIGINT NOT NULL,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL,
    booking_status ENUM('PENDING', 'CONFIRMED', 'CANCELLED', 'COMPLETED', 'EXPIRED') DEFAULT 'PENDING',
    booking_code VARCHAR(50) UNIQUE,
    passenger_count INT,
    special_requests TEXT,
    cancellation_reason TEXT,
    refund_amount DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (trip_id) REFERENCES trips(id)
);

-- Create booking_seats table (many-to-many relationship)
CREATE TABLE booking_seats (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    booking_id BIGINT NOT NULL,
    seat_id BIGINT NOT NULL,
    passenger_name VARCHAR(100),
    passenger_age INT,
    passenger_gender ENUM('MALE', 'FEMALE', 'OTHER'),
    seat_fare DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES bookings(id),
    FOREIGN KEY (seat_id) REFERENCES seats(id)
);

-- Create payments table
CREATE TABLE payments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    booking_id BIGINT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM('CREDIT_CARD', 'DEBIT_CARD', 'NET_BANKING', 'UPI', 'WALLET', 'CASH') NOT NULL,
    payment_status ENUM('PENDING', 'SUCCESS', 'FAILED', 'CANCELLED', 'REFUNDED', 'PARTIALLY_REFUNDED') DEFAULT 'PENDING',
    transaction_id VARCHAR(100) UNIQUE,
    payment_gateway VARCHAR(50),
    gateway_response TEXT,
    payment_date TIMESTAMP NULL,
    failure_reason TEXT,
    refund_amount DECIMAL(10,2),
    refund_date TIMESTAMP NULL,
    refund_reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES bookings(id)
);

-- Create tickets table
CREATE TABLE tickets (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    booking_id BIGINT NOT NULL,
    ticket_number VARCHAR(50) UNIQUE,
    qr_code TEXT,
    qr_code_data TEXT,
    pdf_path VARCHAR(255),
    is_valid BOOLEAN DEFAULT TRUE,
    validated_at TIMESTAMP NULL,
    validation_count INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES bookings(id)
);

-- Insert sample data

-- Insert admin user
INSERT INTO users (name, email, phone, password, role) VALUES 
('Admin User', 'admin@busticket.com', '1234567890', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'ADMIN');

-- Insert sample buses
INSERT INTO buses (bus_number, bus_type, operator_name, total_seats, amenities) VALUES 
('BUS001', 'AC_SLEEPER', 'Express Travels', 40, '["WiFi", "USB Charging", "Water Bottle", "Blanket"]'),
('BUS002', 'NON_AC_SEATER', 'City Transport', 35, '["Water Bottle"]'),
('BUS003', 'LUXURY', 'Premium Coaches', 30, '["WiFi", "USB Charging", "Water Bottle", "Blanket", "Snacks", "Entertainment"]'),
('BUS004', 'AC_SEATER', 'Metro Express', 45, '["WiFi", "USB Charging", "Water Bottle"]');

-- Insert sample routes
INSERT INTO routes (source, destination, distance, duration, route_code, stops) VALUES 
('New York', 'Boston', 215.0, 240, 'NYC-BOS-001', '["Hartford", "Worcester"]'),
('Los Angeles', 'San Francisco', 382.0, 360, 'LAX-SFO-001', '["Bakersfield", "Fresno", "San Jose"]'),
('Chicago', 'Detroit', 283.0, 300, 'CHI-DET-001', '["Gary", "South Bend", "Ann Arbor"]'),
('Miami', 'Orlando', 235.0, 180, 'MIA-ORL-001', '["Fort Lauderdale", "West Palm Beach"]'),
('Seattle', 'Portland', 173.0, 180, 'SEA-PDX-001', '["Tacoma", "Olympia", "Vancouver"]');

-- Insert sample trips
INSERT INTO trips (bus_id, route_id, trip_date, departure_time, arrival_time, fare, available_seats, trip_code) VALUES 
(1, 1, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '08:00:00', '12:00:00', 45.00, 40, CONCAT('TRIP-', DATE_FORMAT(DATE_ADD(CURDATE(), INTERVAL 1 DAY), '%Y%m%d'), '-0800-001')),
(2, 2, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '09:00:00', '15:00:00', 35.00, 35, CONCAT('TRIP-', DATE_FORMAT(DATE_ADD(CURDATE(), INTERVAL 1 DAY), '%Y%m%d'), '-0900-001')),
(3, 3, DATE_ADD(CURDATE(), INTERVAL 2 DAY), '10:00:00', '15:00:00', 40.00, 30, CONCAT('TRIP-', DATE_FORMAT(DATE_ADD(CURDATE(), INTERVAL 2 DAY), '%Y%m%d'), '-1000-001')),
(4, 4, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '14:00:00', '17:00:00', 25.00, 45, CONCAT('TRIP-', DATE_FORMAT(DATE_ADD(CURDATE(), INTERVAL 1 DAY), '%Y%m%d'), '-1400-001')),
(1, 5, DATE_ADD(CURDATE(), INTERVAL 3 DAY), '07:00:00', '10:00:00', 30.00, 40, CONCAT('TRIP-', DATE_FORMAT(DATE_ADD(CURDATE(), INTERVAL 3 DAY), '%Y%m%d'), '-0700-001'));

-- Insert sample seats for each trip
INSERT INTO seats (trip_id, seat_number, seat_type) 
SELECT 
    t.id,
    s.seat_num,
    CASE 
        WHEN s.seat_num % 4 = 1 THEN 'WINDOW'
        WHEN s.seat_num % 4 = 2 THEN 'AISLE'
        WHEN s.seat_num % 4 = 3 THEN 'AISLE'
        ELSE 'WINDOW'
    END
FROM trips t
CROSS JOIN (
    SELECT 1 as seat_num UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10 UNION
    SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20 UNION
    SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30 UNION
    SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35 UNION SELECT 36 UNION SELECT 37 UNION SELECT 38 UNION SELECT 39 UNION SELECT 40
) s
WHERE s.seat_num <= (SELECT total_seats FROM buses WHERE id = t.bus_id);

-- Create indexes for better performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_trips_date_status ON trips(trip_date, trip_status);
CREATE INDEX idx_trips_route ON trips(route_id);
CREATE INDEX idx_trips_bus ON trips(bus_id);
CREATE INDEX idx_bookings_user ON bookings(user_id);
CREATE INDEX idx_bookings_trip ON bookings(trip_id);
CREATE INDEX idx_bookings_status ON bookings(booking_status);
CREATE INDEX idx_seats_trip ON seats(trip_id);
CREATE INDEX idx_seats_status ON seats(seat_status);
CREATE INDEX idx_payments_booking ON payments(booking_id);
CREATE INDEX idx_payments_status ON payments(payment_status);

-- Create views for common queries
CREATE VIEW trip_details AS
SELECT 
    t.id,
    t.trip_code,
    t.trip_date,
    t.departure_time,
    t.arrival_time,
    t.fare,
    t.available_seats,
    t.trip_status,
    b.bus_number,
    b.bus_type,
    b.operator_name,
    r.source,
    r.destination,
    r.distance,
    r.duration
FROM trips t
JOIN buses b ON t.bus_id = b.id
JOIN routes r ON t.route_id = r.id
WHERE t.is_active = TRUE;

CREATE VIEW booking_summary AS
SELECT 
    b.id,
    b.booking_code,
    b.booking_date,
    b.total_amount,
    b.booking_status,
    b.passenger_count,
    u.name as customer_name,
    u.email as customer_email,
    t.trip_code,
    t.trip_date,
    t.departure_time,
    t.arrival_time,
    r.source,
    r.destination
FROM bookings b
JOIN users u ON b.user_id = u.id
JOIN trips t ON b.trip_id = t.id
JOIN routes r ON t.route_id = r.id;

-- Create stored procedures
DELIMITER //

CREATE PROCEDURE GetAvailableSeats(IN tripId BIGINT)
BEGIN
    SELECT 
        s.id,
        s.seat_number,
        s.seat_type,
        s.seat_status,
        s.is_booked,
        s.is_hold
    FROM seats s
    WHERE s.trip_id = tripId
    AND s.seat_status = 'AVAILABLE'
    AND s.is_booked = FALSE
    AND (s.is_hold = FALSE OR s.hold_expiry < NOW())
    ORDER BY s.seat_number;
END //

CREATE PROCEDURE GetTripRevenue(IN startDate DATE, IN endDate DATE)
BEGIN
    SELECT 
        t.trip_code,
        r.source,
        r.destination,
        t.trip_date,
        COUNT(b.id) as total_bookings,
        SUM(b.total_amount) as total_revenue,
        AVG(b.total_amount) as avg_booking_value
    FROM trips t
    JOIN routes r ON t.route_id = r.id
    LEFT JOIN bookings b ON t.id = b.trip_id AND b.booking_status = 'CONFIRMED'
    WHERE t.trip_date BETWEEN startDate AND endDate
    GROUP BY t.id, t.trip_code, r.source, r.destination, t.trip_date
    ORDER BY t.trip_date DESC;
END //

DELIMITER ;

-- Grant permissions (adjust as needed for your environment)
-- GRANT ALL PRIVILEGES ON bus_ticket_db.* TO 'your_username'@'localhost';
-- FLUSH PRIVILEGES;

COMMIT;
