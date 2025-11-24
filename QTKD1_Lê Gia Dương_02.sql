CREATE DATABASE ProjectManagement;
USE ProjectManagement;
CREATE TABLE Employees (
    EmployeeId VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    HireDate DATE,
    Salary DECIMAL(10,2) DEFAULT 5000,
    Department ENUM('IT', 'KeToan', 'NhanSu')
);
CREATE TABLE Project (
    ProjectId VARCHAR(10) PRIMARY KEY,
    ProjectName VARCHAR(100) NOT NULL,
    Budget DECIMAL(15,2)
);
CREATE TABLE Assignment (
    EmployeeId VARCHAR(10),
    ProjectId VARCHAR(10),
    WorkedHours INT NOT NULL,

    PRIMARY KEY (EmployeeId, ProjectId),
    FOREIGN KEY (EmployeeId) REFERENCES Employees(EmployeeId),
    FOREIGN KEY (ProjectId) REFERENCES Project(ProjectId)
);
INSERT INTO Employees VALUES 
('NV01', 'Nguyen Tuan Anh', '2022-01-10', 1500.00, 'IT'),
('NV02', 'Tran Thi Mai', '2021-05-20', 1200.00, 'KeToan'),
('NV03', 'Le Van Hung', '2023-03-15', 1400.00, 'IT'),
('NV04', 'Pham Minh Tuan', '2020-11-02', 1600.00, 'NhanSu'),
('NV05', 'Hoang Thi Lan', '2022-08-01', 1300.00, 'IT');
INSERT INTO Project VALUES
('DA01', 'Website Ban Hang', 50000.00),
('DA02', 'Phan Mem Noi Bo', 30000.00),
('DA03', 'Tuyen Dung Tai Nang', 10000.00);
INSERT INTO Assignment VALUES
('NV01', 'DA01', 100),
('NV01', 'DA02', 50),
('NV02', 'DA02', 80),
('NV03', 'DA01', 120),
('NV03', 'DA03', 30),
('NV04', 'DA03', 60),
('NV05', 'DA01', 90);
UPDATE Project
SET Budget = Budget + 5000
WHERE ProjectId = 'DA01';
UPDATE Assignment
SET WorkedHours = 60
WHERE EmployeeId = 'NV01' AND ProjectId = 'DA02';
DELETE FROM Assignment
WHERE EmployeeId = 'NV03' AND ProjectId = 'DA03';
SELECT EmployeeId, FullName, Salary
FROM Employees
WHERE Department = 'IT';
SELECT ProjectId, ProjectName
FROM Project
WHERE Budget >= 40000;
SELECT EmployeeId, WorkedHours
FROM Assignment
WHERE ProjectId = 'DA01';
SELECT *
FROM Employees
WHERE FullName LIKE '%Tuan%';
SELECT EmployeeId, FullName, Department, Salary
FROM Employees
ORDER BY Salary DESC;
SELECT *
FROM Employees
ORDER BY Salary ASC
LIMIT 3;



