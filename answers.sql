CREATE DATABASE ClinicDB;

USE ClinicDB;


-- Create Tables

CREATE TABLE Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    email VARCHAR(100) UNIQUE,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    phone VARCHAR(20) UNIQUE,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT UNIQUE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    method ENUM('Cash', 'Card', 'Insurance') NOT NULL,
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);


-- Insert Sample Data

-- Departments
INSERT INTO Departments (name) VALUES
('Cardiology'),
('Pediatrics'),
('Dermatology'),
('Orthopedics');

-- Doctors
INSERT INTO Doctors (name, specialization, phone, email, department_id) VALUES
('Dr. Alice Smith', 'Cardiologist', '0712345678', 'alice.smith@clinic.com', 1),
('Dr. John Doe', 'Pediatrician', '0723456789', 'john.doe@clinic.com', 2),
('Dr. Sarah Lee', 'Dermatologist', '0734567890', 'sarah.lee@clinic.com', 3),
('Dr. Mark Brown', 'Orthopedic Surgeon', '0745678901', 'mark.brown@clinic.com', 4);

-- Patients
INSERT INTO Patients (name, dob, gender, phone, email) VALUES
('Michael Johnson', '1990-05-12', 'Male', '0791112233', 'michael.j@clinicmail.com'),
('Emily Davis', '1985-09-23', 'Female', '0792223344', 'emily.d@clinicmail.com'),
('Daniel Wilson', '2000-01-15', 'Male', '0793334455', 'daniel.w@clinicmail.com'),
('Sophia Martinez', '1995-11-08', 'Female', '0794445566', 'sophia.m@clinicmail.com');

-- Appointments
INSERT INTO Appointments (patient_id, doctor_id, appointment_date, appointment_time, status) VALUES
(1, 1, '2025-09-25', '10:00:00', 'Scheduled'),
(2, 2, '2025-09-26', '11:30:00', 'Completed'),
(3, 3, '2025-09-27', '09:00:00', 'Scheduled'),
(4, 4, '2025-09-20', '14:00:00', 'Cancelled');

-- Payments
INSERT INTO Payments (appointment_id, amount, payment_date, method) VALUES
(2, 5000.00, '2025-09-26', 'Card');
