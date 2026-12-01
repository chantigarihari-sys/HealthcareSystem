HEALTHCARE DATABASE - 25 SQL PRACTICE QUERIES
Tables: Patients, Doctors, Appointments, MedicalRecords, Payments

1. Count the total number of patients
SELECT COUNT(*) AS Total_Patients
FROM Patients;

2. Count the total number of doctors
SELECT COUNT(*) AS Total_Doctors
FROM Doctors;

3. Count the total number of appointments
SELECT COUNT(*) AS Total_Appointments
FROM Appointments;

4. Count appointments by Appointment_Status
SELECT
    Appointment_Status,
    COUNT(*) AS Total_Appointments
FROM Appointments
GROUP BY Appointment_Status;

5. Count appointments by Doctor_ID
SELECT
    Doctor_ID,
    COUNT(*) AS Total_Appointments
FROM Appointments
GROUP BY Doctor_ID;

6. Count appointments by Department using a JOIN to Doctors
SELECT
    d.Department,
    COUNT(*) AS Total_Appointments
FROM Appointments a
JOIN Doctors d
    ON a.Doctor_ID = d.Doctor_ID
GROUP BY d.Department;

7. Find the earliest and latest appointment dates
SELECT
    MIN(Appointment_DateTime) AS Earliest_Appointment,
    MAX(Appointment_DateTime) AS Latest_Appointment
FROM Appointments;

8. Count distinct patients who have appointments
SELECT COUNT(DISTINCT Patient_ID) AS Patients_With_Appointments
FROM Appointments;

9. Find the number of appointments per doctor and sort highest to lowest
SELECT
    Doctor_ID,
    COUNT(*) AS Total_Appointments
FROM Appointments
GROUP BY Doctor_ID
ORDER BY Total_Appointments DESC;

10. Find doctors with more than 5 appointments using GROUP BY and HAVING
SELECT
    Doctor_ID,
    COUNT(*) AS Total_Appointments
FROM Appointments
GROUP BY Doctor_ID
HAVING COUNT(*) > 5;

11. Count appointments by doctor and appointment status
SELECT
    Doctor_ID,
    Appointment_Status,
    COUNT(*) AS Total_Appointments
FROM Appointments
GROUP BY Doctor_ID, Appointment_Status
ORDER BY Doctor_ID;

12. Count appointments by Speciality and show specialities with at least 3 appointments
SELECT
    d.Speciality,
    COUNT(*) AS Total_Appointments
FROM Appointments a
JOIN Doctors d
    ON a.Doctor_ID = d.Doctor_ID
GROUP BY d.Speciality
HAVING COUNT(*) >= 3;

13. Count appointments by city by joining Patients and Appointments
SELECT
    p.City,
    COUNT(*) AS Total_Appointments
FROM Patients p
JOIN Appointments a
    ON p.Patient_ID = a.Patient_ID
GROUP BY p.City;

14. Find patients with more than one appointment using GROUP BY and HAVING
SELECT
    Patient_ID,
    COUNT(*) AS Total_Appointments
FROM Appointments
GROUP BY Patient_ID
HAVING COUNT(*) > 1;

15. Find the number of scheduled appointments per doctor
SELECT
    Doctor_ID,
    COUNT(*) AS Scheduled_Appointments
FROM Appointments
WHERE Appointment_Status = 'Scheduled'
GROUP BY Doctor_ID;

16. INNER JOIN Appointments, Patients and Doctors
SELECT
    a.Appointment_ID,
    p.Patient_Name,
    d.Doctor_Name,
    a.Appointment_Status
FROM Appointments a
INNER JOIN Patients p
    ON a.Patient_ID = p.Patient_ID
INNER JOIN Doctors d
    ON a.Doctor_ID = d.Doctor_ID;

17. LEFT JOIN Patients to Appointments to list all patients, including those with no appointment
SELECT
    p.Patient_ID,
    p.Patient_Name,
    a.Appointment_ID,
    a.Appointment_DateTime,
    a.Appointment_Status
FROM Patients p
LEFT JOIN Appointments a
    ON p.Patient_ID = a.Patient_ID;

18. LEFT JOIN Doctors to Appointments to list all doctors, including doctors with no appointments
SELECT
    d.Doctor_ID,
    d.Doctor_Name,
    a.Appointment_ID,
    a.Appointment_DateTime,
    a.Appointment_Status
FROM Doctors d
LEFT JOIN Appointments a
    ON d.Doctor_ID = a.Doctor_ID;

19. Use RIGHT JOIN to retain every appointment while displaying patient details
SELECT
    p.Patient_ID,
    p.Patient_Name,
    a.Appointment_ID,
    a.Appointment_DateTime,
    a.Appointment_Status
FROM Patients p
RIGHT JOIN Appointments a
    ON p.Patient_ID = a.Patient_ID;

20. Find patients who have never booked an appointment using LEFT JOIN and IS NULL
SELECT
    p.Patient_ID,
    p.Patient_Name,
    p.City
FROM Patients p
LEFT JOIN Appointments a
    ON p.Patient_ID = a.Patient_ID
WHERE a.Appointment_ID IS NULL;

21. Find doctors who have no appointments using LEFT JOIN and IS NULL
SELECT
    d.Doctor_ID,
    d.Doctor_Name,
    d.Speciality
FROM Doctors d
LEFT JOIN Appointments a
    ON d.Doctor_ID = a.Doctor_ID
WHERE a.Appointment_ID IS NULL;

22. Emulate FULL OUTER JOIN between Doctors and Appointments in MySQL
-- MySQL does not directly support FULL OUTER JOIN.
-- UNION combines the LEFT JOIN and RIGHT JOIN result sets.
SELECT
    d.Doctor_ID,
    d.Doctor_Name,
    a.Appointment_ID,
    a.Appointment_DateTime
FROM Doctors d
LEFT JOIN Appointments a
    ON d.Doctor_ID = a.Doctor_ID

UNION

SELECT
    d.Doctor_ID,
    d.Doctor_Name,
    a.Appointment_ID,
    a.Appointment_DateTime
FROM Doctors d
RIGHT JOIN Appointments a
    ON d.Doctor_ID = a.Doctor_ID;

23. Count appointments by doctor speciality and appointment status
SELECT
    d.Speciality,
    a.Appointment_Status,
    COUNT(*) AS Total_Appointments
FROM Appointments a
JOIN Doctors d
    ON a.Doctor_ID = d.Doctor_ID
GROUP BY d.Speciality, a.Appointment_Status
ORDER BY d.Speciality, a.Appointment_Status;

24. Find the top 3 doctors by appointment count
SELECT
    d.Doctor_ID,
    d.Doctor_Name,
    COUNT(*) AS Total_Appointments
FROM Appointments a
JOIN Doctors d
    ON a.Doctor_ID = d.Doctor_ID
GROUP BY d.Doctor_ID, d.Doctor_Name
ORDER BY Total_Appointments DESC
LIMIT 3;

25. Count appointments per city (this counts appointments, not distinct patients)
SELECT
    p.City,
    COUNT(a.Appointment_ID) AS Total_Appointments
FROM Patients p
JOIN Appointments a
    ON p.Patient_ID = a.Patient_ID
GROUP BY p.City
ORDER BY Total_Appointments DESC;
