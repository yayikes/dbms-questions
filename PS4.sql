-- =========================
-- Consider Following Schema
--Employee (Employee_id, First_name, Last_name , Hire_date, Salary, Job_title, Manager_id,
--department_id) Departments(Department_id, Department_name, Manager_id, Location_id)
--Locations(Location_id , Street_address , Postal_code, city, state, Country_id)
--Manager(Manager_id, Manager_name)

-- =========================

CREATE TABLE Manager (
    Manager_id INT PRIMARY KEY,
    Manager_name VARCHAR(100)
);

CREATE TABLE Locations (
    Location_id INT PRIMARY KEY,
    Street_address VARCHAR(255),
    Postal_code VARCHAR(20),
    City VARCHAR(100),
    State VARCHAR(100),
    Country_id VARCHAR(10)
);

CREATE TABLE Departments (
    Department_id INT PRIMARY KEY,
    Department_name VARCHAR(100),
    Manager_id INT,
    Location_id INT,
    FOREIGN KEY (Manager_id) REFERENCES Manager(Manager_id),
    FOREIGN KEY (Location_id) REFERENCES Locations(Location_id)
);

CREATE TABLE Employee (
    Employee_id INT PRIMARY KEY,
    First_name VARCHAR(100),
    Last_name VARCHAR(100),
    Hire_date DATE,
    Salary DECIMAL(10,2),
    Job_title VARCHAR(100),
    Manager_id INT,
    Department_id INT,
    FOREIGN KEY (Manager_id) REFERENCES Manager(Manager_id),
    FOREIGN KEY (Department_id) REFERENCES Departments(Department_id)
);


-- =========================
-- QUERY 1
-- Employees earning more than average salary in IT departments
-- =========================

SELECT e.First_name, e.Last_name, e.Salary
FROM Employee e
JOIN Departments d ON e.Department_id = d.Department_id
WHERE e.Salary > (
    SELECT AVG(Salary) FROM Employee
    )
AND d.Department_name LIKE '%IT%';


-- =========================
-- QUERY 2
-- Employees earning minimum salary (overall)
-- =========================

SELECT First_name, Last_name, Salary
FROM Employee
WHERE Salary = (
    SELECT MIN(Salary) FROM Employee
    );


-- =========================
-- QUERY 3
-- Employees earning above average salary in their department
-- =========================

SELECT e.Employee_id, e.First_name, e.Last_name, e.Salary
FROM Employee e
WHERE e.Salary > (
    SELECT AVG(Salary)
    FROM Employee
    WHERE Department_id = e.Department_id
);
--tya respective department chach avg sal should be less than emp salary

-- =========================
-- QUERY 4
-- Department name, manager name, and city
-- =========================

SELECT d.Department_name, m.Manager_name, l.City
FROM Departments d
JOIN Manager m ON d.Manager_id = m.Manager_id
JOIN Locations l ON d.Location_id = l.Location_id;


-- =========================
-- QUERY 5
-- Managers with more than 15 years of experience
--A MANAGER IS AN EMPLOYEE FIRST
-- =========================

SELECT e.First_name, e.Last_name, e.Hire_date, e.Salary
FROM Employee e
WHERE e.Job_title LIKE '%Manager%'
AND TIMESTAMPDIFF(YEAR, e.Hire_date, CURDATE()) > 15;