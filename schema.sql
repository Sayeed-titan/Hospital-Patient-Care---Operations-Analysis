-- =====================================================
-- PROJECT: Hospital Patient Care & Operations Analysis
-- Domain: Healthcare
-- Objective: Analyze patient admissions, length of stay,
--            readmissions, and treatment outcomes
-- Skills: Complex SQL, Joins, CTEs, Window Functions
-- =====================================================


-- Create Database
CREATE DATABASE HospitalCareDB;
GO
USE HospitalCareDB;
GO

-- =====================================================
-- TABLE 1: Patients (Demographics)
-- =====================================================
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(100),
    DateOfBirth DATE,
    Gender VARCHAR(10),
    BloodType VARCHAR(5),
    City VARCHAR(50),
    InsuranceProvider VARCHAR(50),
    RegistrationDate DATE
);

-- =====================================================
-- TABLE 2: Doctors
-- =====================================================
CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(100),
    Specialization VARCHAR(50),
    Department VARCHAR(50),
    YearsExperience INT
);

-- =====================================================
-- TABLE 3: Admissions
-- =====================================================
CREATE TABLE Admissions (
    AdmissionID INT PRIMARY KEY,
    PatientID INT FOREIGN KEY REFERENCES Patients(PatientID),
    DoctorID INT FOREIGN KEY REFERENCES Doctors(DoctorID),
    AdmissionDate DATE,
    DischargeDate DATE,
    AdmissionType VARCHAR(20), -- Emergency, Elective, Urgent
    DiagnosisCode VARCHAR(10),
    Diagnosis VARCHAR(100),
    RoomType VARCHAR(20), -- ICU, General, Private
    TreatmentOutcome VARCHAR(20) -- Recovered, Referred, Deceased
);

-- =====================================================
-- TABLE 4: Medical Procedures
-- =====================================================
CREATE TABLE Procedures (
    ProcedureID INT PRIMARY KEY,
    AdmissionID INT FOREIGN KEY REFERENCES Admissions(AdmissionID),
    ProcedureName VARCHAR(100),
    ProcedureDate DATE,
    ProcedureCost DECIMAL(10,2)
);

-- =====================================================
-- TABLE 5: Lab Tests
-- =====================================================
CREATE TABLE LabTests (
    TestID INT PRIMARY KEY,
    AdmissionID INT FOREIGN KEY REFERENCES Admissions(AdmissionID),
    TestName VARCHAR(100),
    TestDate DATE,
    TestResult VARCHAR(50),
    TestCost DECIMAL(10,2)
);