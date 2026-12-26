CREATE database HospitalAnalytics
use HospitalAnalytics

SELECT TOP (10) * FROM Dim_Doctor
SELECT TOP (10) * FROM Dim_Hospital
SELECT TOP (10) * FROM Dim_Patient
SELECT TOP (10) * FROM Fact_Visits

SELECT COUNT(*) FROM Dim_Doctor
SELECT COUNT(*) FROM Dim_Hospital
SELECT COUNT(*) FROM Dim_Patient
SELECT COUNT(*) FROM Fact_Visits