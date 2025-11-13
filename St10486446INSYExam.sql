CREATE SCHEMA IF NOT EXISTS St10486446InsyExam;
USE St10486446InsyExam ;
-- Q.3.1 Write an SQL statement to create the Patient table. (5)
CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50) NOT NULL,
    PatientSurname VARCHAR(50) NOT NULL,
    PatientDOB DATE NOT NULL
);

-- Q.3.2 Write an SQL statement to create the Doctor table. (4)
CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(50) NOT NULL,
    DoctorSurname VARCHAR(50) NOT NULL
);

-- Q.3.3 Write an SQL statement to create the Appointments table. (9)
CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE NOT NULL,
    AppointmentTime TIME NOT NULL,
    AppointmentDuration INT NOT NULL,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

-- Q.3.4 Write SQL statements to insert the following data: (11)

-- Insert data into Patient table
INSERT INTO Patient (PatientID, PatientName, PatientSurname, PatientDOB) 
VALUES 
(1, 'Debbie', 'Theart', '1980-03-17'),
(2, 'Thomas', 'Duncan', '1976-08-12');

-- Insert data into Doctor table
INSERT INTO Doctor (DoctorID, DoctorName, DoctorSurname) 
VALUES 
(1, 'Zintle', 'Nukani'),
(2, 'Ravi', 'Maharaj');

-- Insert data into Appointment table
INSERT INTO Appointment (AppointmentID, AppointmentDate, AppointmentTime, AppointmentDuration, DoctorID, PatientID) 
VALUES 
(1, '2025-01-15', '09:00:00', 15, 2, 1),
(2, '2025-01-18', '15:00:00', 30, 2, 2),
(3, '2025-01-20', '10:00:00', 15, 1, 1),
(4, '2025-01-21', '11:00:00', 15, 2, 1);

-- Q.3.5 Write an SQL statement to display all the appointments between 2025-01-16 and 2025-01-20 (inclusive). (4)
SELECT * 
FROM Appointment 
WHERE AppointmentDate BETWEEN '2025-01-16' AND '2025-01-20';

-- Q.3.6 Write a SQL statement to display the names and surnames of patients with the total number of appointments they have. 
-- Sort the results in descending order based on the number of appointments. (6)
SELECT 
    p.PatientName, 
    p.PatientSurname, 
    COUNT(a.AppointmentID) AS TotalAppointments
FROM Patient p
LEFT JOIN Appointment a ON p.PatientID = a.PatientID
GROUP BY p.PatientID, p.PatientName, p.PatientSurname
ORDER BY TotalAppointments DESC;


-- Q.3.7 Create a view that gets a list of all the patients that have appointments with the doctor with Doctor ID 2. 
-- Include just the name and surname of the patients in the result and sort results in ascending alphabetical order according to surname. (6)
CREATE VIEW PatientsWithDoctor2 AS
SELECT DISTINCT
    p.PatientName,
    p.PatientSurname
FROM Patient p
JOIN Appointment a ON p.PatientID = a.PatientID
WHERE a.DoctorID = 2
ORDER BY p.PatientSurname ASC;

