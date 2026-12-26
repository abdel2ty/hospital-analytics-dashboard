USE HospitalAnalytics;

--1: Show each hospital name and the total number of visits recorded there
SELECT HospitalName, COUNT(*) AS TotalVisits
FROM Fact_Visits
JOIN Dim_Hospital
ON Fact_Visits.HospitalID = Dim_Hospital.HospitalID
GROUP BY HospitalName;

--2: Show each doctor's name and specialty with the total revenue generated from their visits.
SELECT DoctorName, Specialty, SUM(Cost) AS TotalRevenue
FROM Fact_Visits
JOIN Dim_Doctor
ON Fact_Visits.DoctorID = Dim_Doctor.DoctorID
GROUP BY Dim_Doctor.DoctorID, DoctorName, Specialty
ORDER BY TotalRevenue DESC;

--3: Calculate the average visit cost for each medical specialty.
SELECT Specialty, CAST(AVG(Cost * 1.0) AS DECIMAL(10,2)) AS AvgCost
FROM Fact_Visits
JOIN Dim_Doctor
ON Fact_Visits.DoctorID = Dim_Doctor.DoctorID
GROUP BY Specialty;

--4: Show total revenue for each city, sorted from highest to lowest.
SELECT City, SUM(Cost) AS TotalRevenue
FROM Fact_Visits
JOIN Dim_Hospital
ON Fact_Visits.HospitalID = Dim_Hospital.HospitalID
GROUP BY City
ORDER BY TotalRevenue DESC;

--5: Show each visit status and its number of visits.
SELECT VisitStatus, COUNT(*) AS Total
FROM Fact_Visits
GROUP BY VisitStatus;

--6: For each hospital, calculate total visits and total revenue. Display only hospitals with more than 200 visits.
SELECT HospitalName, COUNT(*) AS TotalVisits, SUM(Cost) AS TotalRevenue
FROM Fact_Visits
JOIN Dim_Hospital
ON Fact_Visits.HospitalID = Dim_Hospital.HospitalID
GROUP BY HospitalName
HAVING COUNT(*) > 200;

--7: Find doctors whose total visit revenue is greater than 25,000.
SELECT DoctorName, SUM(Cost) AS TotalRevenue
FROM Fact_Visits
JOIN Dim_Doctor
ON Fact_Visits.DoctorID = Dim_Doctor.DoctorID
GROUP BY DoctorName
HAVING SUM(Cost) > 25000;

--8: Show the top 5 patients by total number of visits, including patient name and gender
SELECT TOP (5) Dim_Patient.PatientID, PatientName, Gender, COUNT(*) AS TotalVisits
FROM Fact_Visits
JOIN Dim_Patient
ON Fact_Visits.PatientID = Dim_Patient.PatientID
GROUP BY Dim_Patient.PatientID, PatientName, Gender
ORDER BY TotalVisits DESC;

--9: For each specialty and hospital, calculate the total number of visits and the average visit cost.
SELECT Specialty, HospitalName, COUNT(*) AS TotalVisits, CAST(AVG(Cost * 1.0) AS DECIMAL(10,2)) AS AvgCost
FROM Fact_Visits
JOIN Dim_Doctor
ON Fact_Visits.DoctorID = Dim_Doctor.DoctorID
JOIN Dim_Hospital
ON Fact_Visits.HospitalID = Dim_Hospital.HospitalID
GROUP BY Specialty, HospitalName;

--10: Show monthly revenue for each hospital, including hospital name, year, month, and total revenue.
SELECT HospitalName, YEAR(VisitDate) AS VisitYear, MONTH(VisitDate) AS VisitMonth, SUM(Cost) AS TotalRevenue
FROM Fact_Visits
JOIN Dim_Hospital
ON Fact_Visits.HospitalID = Dim_Hospital.HospitalID
GROUP BY HospitalName, YEAR(VisitDate), MONTH(VisitDate)
ORDER BY VisitYear, VisitMonth, HospitalName;
