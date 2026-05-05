set SQL_SAFE_UPDATES = false;
DROP DATABASE test;
CREATE DATABASE test;

USE test;

-- Bảng bệnh nhân
CREATE TABLE Patients(
	Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(255)
);

-- Bảng Khoa
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

-- Bảng Hóa đơn (Kết nối bệnh nhân và khoa)
CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2),
    FOREIGN KEY(Patient_ID) REFERENCES Patients(Patient_ID),
    FOREIGN KEY(Dept_ID) REFERENCES Departments(Dept_ID)
);

-- Chèn dữ liệu Patients (PHẢI trước)
INSERT INTO Patients VALUES 
    (1, 'Nguyen Van A'),
    (2, 'Tran Thi B'),
    (3, 'Le Van C');

-- Chèn dữ liệu Departments
INSERT INTO Departments VALUES 
    (1, 'Nội'), 
    (2, 'Ngoại');

-- Chèn dữ liệu Invoices
INSERT INTO Invoices VALUES 
    (101, 1, 1, 500.00),
    (102, 2, 1, 300.00),
    (103, 3, 2, 1000.00);

CREATE VIEW Department_Revenue_View AS (
	SELECT dep.Dept_Name, COUNT(pat.Patient_ID), SUM(inv.Amount)
    FROM Patients pat
    JOIN Invoices inv ON inv.Patient_ID = pat.Patient_ID
    JOIN Departments dep ON dep.Dept_ID = inv.Dept_ID
    GROUP BY dep.Dept_ID
);

SELECT * FROM Department_Revenue_View