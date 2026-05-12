CREATE DATABASE HospitalFinance;
USE HospitalFinance;

-- Bảng khoa
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

-- Bảng bệnh nhân
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100)
);

-- Bảng hóa đơn
CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10,2)
);

-- Dữ liệu mẫu
INSERT INTO Departments VALUES
(1, 'Noi'),
(2, 'Ngoai');

INSERT INTO Patients VALUES
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(3, 'Le Van C');

INSERT INTO Invoices VALUES
(101, 1, 1, 500.00),
(102, 2, 1, 300.00),
(103, 3, 2, 1000.00);

-- Tạo View báo cáo
CREATE VIEW Department_Revenue_View AS
SELECT
    d.Dept_Name,
    COUNT(i.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
JOIN Invoices i
ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_Name;

-- Xem báo cáo
SELECT * FROM Department_Revenue_View;

-- Kiểm tra UPDATE trên View
UPDATE Department_Revenue_View
SET Total_Revenue = 99999
WHERE Dept_Name = 'Noi';