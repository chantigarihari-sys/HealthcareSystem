CREATE DATABASE healthcare_db_v2;

USE healthcare_db_v2;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100) NOT NULL,
    Date_Of_Birth DATE,
    Gender VARCHAR(10),
    Mobile_Number VARCHAR(15),
    City VARCHAR(50)
);

CREATE TABLE Departments (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(100) NOT NULL,
    Department_Location VARCHAR(100)
);

CREATE TABLE Doctors (
    Doctor_ID INT PRIMARY KEY,
    Doctor_Name VARCHAR(100) NOT NULL,
    Speciality VARCHAR(100),
    Department_ID INT,

    FOREIGN KEY (Department_ID)
        REFERENCES Departments(Department_ID)
);

CREATE TABLE Appointments (
    Appointment_ID INT PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Doctor_ID INT NOT NULL,
    Appointment_DateTime DATETIME NOT NULL,
    Appointment_Status VARCHAR(30),

    FOREIGN KEY (Patient_ID)
        REFERENCES Patients(Patient_ID),

    FOREIGN KEY (Doctor_ID)
        REFERENCES Doctors(Doctor_ID)
);

CREATE TABLE MedicalRecords (
    MedicalRecord_ID INT PRIMARY KEY,
    Appointment_ID INT NOT NULL UNIQUE,
    Symptoms VARCHAR(255),
    Diagnosis VARCHAR(255),
    Treatment VARCHAR(255),
    Record_Date DATE,

    FOREIGN KEY (Appointment_ID)
        REFERENCES Appointments(Appointment_ID)
);

CREATE TABLE Payments (
    Payment_ID INT PRIMARY KEY,
    Appointment_ID INT NOT NULL UNIQUE,
    Bill_Amount DECIMAL(10,2) NOT NULL,
    Amount_Paid DECIMAL(10,2) NOT NULL,
    Payment_Status VARCHAR(20),
    Payment_Date DATE,

    FOREIGN KEY (Appointment_ID)
        REFERENCES Appointments(Appointment_ID)
);


CREATE TABLE Medicines (
    Medicine_ID INT PRIMARY KEY,
    Medicine_Name VARCHAR(100) NOT NULL,
    Medicine_Type VARCHAR(50),
    Unit_Price DECIMAL(10,2)
);


CREATE TABLE Prescriptions (
    Prescription_ID INT PRIMARY KEY,
    Appointment_ID INT NOT NULL,
    Medicine_ID INT NOT NULL,
    Dosage VARCHAR(50),
    Frequency VARCHAR(100),
    Duration VARCHAR(50),
    Quantity INT,

    FOREIGN KEY (Appointment_ID)
        REFERENCES Appointments(Appointment_ID),

    FOREIGN KEY (Medicine_ID)
        REFERENCES Medicines(Medicine_ID)
);