-- =========================
-- TABLE CREATION
-- =========================

CREATE TABLE Manager (
    manager_id INT PRIMARY KEY,
    manager_name VARCHAR(100)
);

CREATE TABLE Locations (
    location_id INT PRIMARY KEY,
    street_address VARCHAR(255),
    postal_code VARCHAR(20),
    city VARCHAR(100),
    state VARCHAR(100),
    country_id VARCHAR(50)
);

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    manager_id INT,
    location_id INT,
    FOREIGN KEY (manager_id) REFERENCES Manager(manager_id),
    FOREIGN KEY (location_id) REFERENCES Locations(location_id)
);

CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary DECIMAL(10,2),
    job_title VARCHAR(100),
    manager_id INT,
    department_id INT,
    FOREIGN KEY (manager_id) REFERENCES Manager(manager_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- =========================
-- QUERIES
-- =========================

-- Q1: Employees earning more than 'Singh'
SELECT first_name, last_name, salary
FROM Employee
WHERE salary > (
    SELECT MAX(salary)
    FROM Employee
    WHERE last_name = 'Singh'
);

-- Q2: Employees with manager AND working in US-based department
SELECT e.first_name, e.last_name
FROM Employee e
JOIN Departments d ON e.department_id = d.department_id
JOIN Locations l ON d.location_id = l.location_id
WHERE e.manager_id IS NOT NULL
AND l.country_id = 'US';

-- Q3: Employees earning more than average salary
SELECT first_name, last_name, salary
FROM Employee
WHERE salary > (
    SELECT AVG(salary)
    FROM Employee
);

-- Q4: Employee with their Manager details
SELECT e.employee_id, e.last_name AS employee_name,
       e.manager_id, m.manager_name
FROM Employee e
JOIN Manager m ON e.manager_id = m.manager_id;

-- Q5: Employees hired after 'Jones'
SELECT first_name, last_name, hire_date
FROM Employee
WHERE hire_date > (
    SELECT MAX(hire_date)
    FROM Employee
    WHERE last_name = 'Jones'
);