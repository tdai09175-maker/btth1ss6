DROP DATABASE baitapthuchanh1_db;

CREATE DATABASE baitapthuchanh1_db;

USE baitapthuchanh1_db;

CREATE TABLE Departments (
    DeptId INT PRIMARY KEY AUTO_INCREMENT,
    DeptName VARCHAR(100)
);

CREATE TABLE Employees (
    EmpId INT PRIMARY KEY AUTO_INCREMENT,
    EmpName VARCHAR(100),
    DeptId INT,
    
    FOREIGN KEY (DeptId) REFERENCES Departments(DeptId)
);

INSERT INTO Departments ( DeptName) VALUES
('IT'),
('Sales'),
('Marketing');

INSERT INTO Employees (EmpName, DeptId) VALUES
('Nguyễn Văn Tuấn', 1),
('Trần Mai Phương', 1),
('Lê Quốc Bảo', NULL);

SELECT * FROM Employees e
RIGHT JOIN Departments d
ON e.DeptId = d.DeptId;