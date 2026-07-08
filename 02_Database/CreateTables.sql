-- Schema: Hospital Management System
-- Dialect: MySQL-friendly (mostly ANSI SQL)

USE hospital_management;

CREATE TABLE IF NOT EXISTS Departments (
  department_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  location VARCHAR(100) NULL,
  phone VARCHAR(20) NULL,
  UNIQUE (name)
);

CREATE TABLE IF NOT EXISTS Patients (
  patient_id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  date_of_birth DATE NOT NULL,
  gender VARCHAR(10) NOT NULL,
  phone VARCHAR(20) NULL,
  email VARCHAR(100) NULL,
  address_line1 VARCHAR(120) NULL,
  city VARCHAR(60) NULL,
  state VARCHAR(60) NULL,
  postal_code VARCHAR(20) NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (phone),
  UNIQUE (email)
);

CREATE TABLE IF NOT EXISTS Staff (
  staff_id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  role VARCHAR(30) NOT NULL, -- Doctor, Nurse, Admin, Technician
  department_id INT NULL,
  phone VARCHAR(20) NULL,
  email VARCHAR(100) NULL,
  hire_date DATE NULL,
  is_active TINYINT NOT NULL DEFAULT 1,
  UNIQUE (email)
);

CREATE TABLE IF NOT EXISTS Doctors (
  doctor_id INT PRIMARY KEY AUTO_INCREMENT,
  staff_id INT NOT NULL,
  license_number VARCHAR(30) NOT NULL,
  specialization VARCHAR(80) NULL,
  consultation_fee DECIMAL(10,2) NOT NULL DEFAULT 0,
  UNIQUE (staff_id),
  UNIQUE (license_number)
);

CREATE TABLE IF NOT EXISTS Nurses (
  nurse_id INT PRIMARY KEY AUTO_INCREMENT,
  staff_id INT NOT NULL,
  shift VARCHAR(20) NOT NULL DEFAULT 'Day',
  UNIQUE (staff_id)
);

CREATE TABLE IF NOT EXISTS Rooms (
  room_id INT PRIMARY KEY AUTO_INCREMENT,
  room_number VARCHAR(10) NOT NULL,
  ward VARCHAR(50) NOT NULL,
  room_type VARCHAR(30) NOT NULL, -- General, Semi-Private, Private, ICU
  daily_rate DECIMAL(10,2) NOT NULL DEFAULT 0,
  is_available TINYINT NOT NULL DEFAULT 1,
  UNIQUE (room_number)
);

CREATE TABLE IF NOT EXISTS Appointments (
  appointment_id INT PRIMARY KEY AUTO_INCREMENT,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  appointment_datetime DATETIME NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'Scheduled', -- Scheduled, Completed, Cancelled, No-Show
  reason VARCHAR(200) NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Admissions (
  admission_id INT PRIMARY KEY AUTO_INCREMENT,
  patient_id INT NOT NULL,
  attending_doctor_id INT NOT NULL,
  room_id INT NOT NULL,
  admitted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  discharged_at DATETIME NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'Admitted' -- Admitted, Discharged, Transferred
);

CREATE TABLE IF NOT EXISTS Insurance (
  insurance_id INT PRIMARY KEY AUTO_INCREMENT,
  provider_name VARCHAR(120) NOT NULL,
  provider_phone VARCHAR(20) NULL,
  UNIQUE (provider_name)
);

CREATE TABLE IF NOT EXISTS PatientInsurance (
  patient_insurance_id INT PRIMARY KEY AUTO_INCREMENT,
  patient_id INT NOT NULL,
  insurance_id INT NOT NULL,
  policy_number VARCHAR(60) NOT NULL,
  valid_from DATE NOT NULL,
  valid_to DATE NULL,
  UNIQUE (insurance_id, policy_number)
);

CREATE TABLE IF NOT EXISTS Medicines (
  medicine_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(120) NOT NULL,
  strength VARCHAR(50) NULL,
  unit VARCHAR(20) NOT NULL DEFAULT 'tablet',
  manufacturer VARCHAR(120) NULL,
  UNIQUE (name, strength)
);

CREATE TABLE IF NOT EXISTS Pharmacy (
  pharmacy_id INT PRIMARY KEY AUTO_INCREMENT,
  medicine_id INT NOT NULL,
  quantity_in_stock INT NOT NULL DEFAULT 0,
  reorder_level INT NOT NULL DEFAULT 20,
  unit_price DECIMAL(10,2) NOT NULL DEFAULT 0,
  last_updated DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (medicine_id)
);

CREATE TABLE IF NOT EXISTS MedicalRecords (
  record_id INT PRIMARY KEY AUTO_INCREMENT,
  patient_id INT NOT NULL,
  appointment_id INT NULL,
  admission_id INT NULL,
  diagnosis VARCHAR(255) NULL,
  notes TEXT NULL,
  recorded_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Prescriptions (
  prescription_id INT PRIMARY KEY AUTO_INCREMENT,
  appointment_id INT NOT NULL,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  prescribed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS PrescriptionItems (
  prescription_item_id INT PRIMARY KEY AUTO_INCREMENT,
  prescription_id INT NOT NULL,
  medicine_id INT NOT NULL,
  dosage VARCHAR(60) NOT NULL,
  frequency VARCHAR(60) NOT NULL,
  duration_days INT NOT NULL,
  quantity INT NOT NULL
);

CREATE TABLE IF NOT EXISTS Billing (
  bill_id INT PRIMARY KEY AUTO_INCREMENT,
  patient_id INT NOT NULL,
  appointment_id INT NULL,
  admission_id INT NULL,
  bill_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  total_amount DECIMAL(12,2) NOT NULL DEFAULT 0,
  status VARCHAR(20) NOT NULL DEFAULT 'Unpaid' -- Unpaid, Partially Paid, Paid, Cancelled
);

CREATE TABLE IF NOT EXISTS Payments (
  payment_id INT PRIMARY KEY AUTO_INCREMENT,
  bill_id INT NOT NULL,
  paid_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  amount DECIMAL(12,2) NOT NULL,
  method VARCHAR(20) NOT NULL, -- Cash, Card, UPI, BankTransfer, Insurance
  reference_no VARCHAR(60) NULL
);

