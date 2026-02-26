show databases;

Create database Sanjaydb;
use Sanjaydb;

CREATE TABLE EmployeeSkills_UNF (
    emp_id INT,
    emp_name VARCHAR(50),
    skill1 VARCHAR(50),
    skill2 VARCHAR(50),
    dept_name VARCHAR(50),
    dept_manager VARCHAR(50)
);

INSERT INTO EmployeeSkills_UNF VALUES
(1, 'Rahul', 'Python', 'SQL', 'Analytics', 'Mr. Kumar'),
(2, 'Sneha', 'Excel', 'Power BI', 'Finance', 'Ms. Mehta');

SELECT * FROM EmployeeSkills_UNF;

CREATE TABLE EmployeeSkills_1NF (
    emp_id INT,
    emp_name VARCHAR(50),
    skill_name VARCHAR(50),
    dept_name VARCHAR(50),
    dept_manager VARCHAR(50)
);

INSERT INTO EmployeeSkills_1NF VALUES
(1, 'Rahul', 'Python', 'Analytics', 'Mr. Kumar'),
(1, 'Rahul', 'SQL', 'Analytics', 'Mr. Kumar'),
(2, 'Sneha', 'Excel', 'Finance', 'Ms. Mehta'),
(2, 'Sneha', 'Power BI', 'Finance', 'Ms. Mehta');

SELECT * FROM EmployeeSkills_1NF;

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_name VARCHAR(50)
);

CREATE TABLE Skills (
    skill_id INT PRIMARY KEY AUTO_INCREMENT,
    skill_name VARCHAR(50)
);

CREATE TABLE EmployeeSkillMapping (
    emp_id INT,
    skill_id INT,
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id),
    FOREIGN KEY (skill_id) REFERENCES Skills(skill_id)
);

INSERT INTO Employees VALUES
(1, 'Rahul', 'Analytics'),
(2, 'Sneha', 'Finance');

INSERT INTO Skills (skill_name) VALUES
('Python'), ('SQL'), ('Excel'), ('Power BI');

INSERT INTO EmployeeSkillMapping VALUES
(1, 1), (1, 2),
(2, 3), (2, 4);

SELECT * FROM Employees;
SELECT * FROM Skills;
SELECT * FROM EmployeeSkillMapping;

CREATE TABLE Departments (
    dept_name VARCHAR(50) PRIMARY KEY,
    dept_manager VARCHAR(50)
);

INSERT INTO Departments VALUES
('Analytics', 'Mr. Kumar'),
('Finance', 'Ms. Mehta');

ALTER TABLE Employees
ADD FOREIGN KEY (dept_name) REFERENCES Departments(dept_name);

SELECT 
e.emp_name,
s.skill_name,
d.dept_name,
d.dept_manager
FROM EmployeeSkillMapping m
JOIN Employees e ON m.emp_id = e.emp_id
JOIN Skills s ON m.skill_id = s.skill_id
JOIN Departments d ON e.dept_name = d.dept_name;