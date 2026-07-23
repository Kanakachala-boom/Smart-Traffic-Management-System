CREATE DATABASE IF NOT EXISTS traffic_db;
USE traffic_db;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'OFFICER'
);

CREATE TABLE IF NOT EXISTS vehicles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_no VARCHAR(20) NOT NULL UNIQUE,
    owner_name VARCHAR(100) NOT NULL,
    contact_no VARCHAR(15),
    insurance_status VARCHAR(20) DEFAULT 'ACTIVE'
);

CREATE TABLE IF NOT EXISTS violations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_no VARCHAR(20) NOT NULL,
    offense_type VARCHAR(100) NOT NULL,
    capture_date DATETIME NOT NULL,
    due_date DATE NOT NULL,
    base_fine DECIMAL(10, 2) NOT NULL,
    insurance_penalty DECIMAL(10, 2) DEFAULT 0.00,
    total_fine DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) DEFAULT 'PENDING',
    FOREIGN KEY (vehicle_no) REFERENCES vehicles(vehicle_no)
);

CREATE TABLE IF NOT EXISTS liability_transfers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    violation_id INT NOT NULL,
    driver_name VARCHAR(100) NOT NULL,
    driver_email VARCHAR(100),
    driver_phone VARCHAR(15),
    driver_license VARCHAR(50),
    transfer_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (violation_id) REFERENCES violations(id)
);

-- Insert dummy data
INSERT INTO users (username, password, role) VALUES ('admin', 'admin123', 'ADMIN') ON DUPLICATE KEY UPDATE username=username;
INSERT INTO users (username, password, role) VALUES ('officer', 'officer123', 'OFFICER') ON DUPLICATE KEY UPDATE username=username;

INSERT INTO vehicles (vehicle_no, owner_name, contact_no, insurance_status) VALUES ('KA37BD4567', 'Jayashree', '9876543210', 'ACTIVE') ON DUPLICATE KEY UPDATE vehicle_no=vehicle_no;
INSERT INTO vehicles (vehicle_no, owner_name, contact_no, insurance_status) VALUES ('KA37DE1234', 'Guru', '8765432109', 'EXPIRED') ON DUPLICATE KEY UPDATE vehicle_no=vehicle_no;
INSERT INTO vehicles (vehicle_no, owner_name, contact_no, insurance_status) VALUES ('KA37BD6789', 'Bunty', '7654321098', 'ACTIVE') ON DUPLICATE KEY UPDATE vehicle_no=vehicle_no;

INSERT INTO violations (vehicle_no, offense_type, capture_date, due_date, base_fine, insurance_penalty, total_fine, status) 
VALUES ('KA37BD4567', 'Over Speed + No Helmet', '2026-05-18 02:29:00', '2026-05-24', 1000.00, 0.00, 1000.00, 'PENDING');
INSERT INTO violations (vehicle_no, offense_type, capture_date, due_date, base_fine, insurance_penalty, total_fine, status) 
VALUES ('KA37DE1234', 'Seatbelt Violation', '2026-05-18 02:28:00', '2026-05-24', 1000.00, 500.00, 1500.00, 'PENDING');
