
CREATE DATABASE IF NOT EXISTS campusbook;

USE campusbook;

-- Users table
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'Student'
);

-- Facilities table
CREATE TABLE Facilities (
    facility_id INT AUTO_INCREMENT PRIMARY KEY,
    facility_name VARCHAR(100) NOT NULL,
    facility_type VARCHAR(50) NOT NULL,
    location VARCHAR(100) NOT NULL,
    capacity INT NOT NULL,
    availability_status VARCHAR(20) DEFAULT 'Available'
);

-- Bookings table
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    facility_id INT NOT NULL,
    student_id VARCHAR(30) NOT NULL,
    major VARCHAR(100) NOT NULL,
    room_number VARCHAR(30) NOT NULL,
    booking_date DATE NOT NULL,
    session VARCHAR(50) NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending',

    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (facility_id) REFERENCES Facilities(facility_id)
);

