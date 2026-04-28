-- Create Customer table
CREATE TABLE Customer (
    CustID INT PRIMARY KEY,
    Name VARCHAR(50),
    Cust_Address VARCHAR(100),
    Phone_no VARCHAR(15),
    Age INT
);

-- Create Branch table
CREATE TABLE Branch (
    Branch_ID INT PRIMARY KEY,
    Branch_Name VARCHAR(50),
    Address VARCHAR(100)
);

-- Create Account table
CREATE TABLE Account (
    Account_no INT PRIMARY KEY,
    Branch_ID INT,
    CustID INT,
    date_open DATE,
    Account_type VARCHAR(50),
    Balance DECIMAL(10,2),
    FOREIGN KEY (Branch_ID) REFERENCES Branch(Branch_ID),
    FOREIGN KEY (CustID) REFERENCES Customer(CustID)
);

-- Insert data into Customer
INSERT INTO Customer VALUES
(1, 'Amit Sharma', 'Pune', '9876543210', 40),
(2, 'Neha Patil', 'Mumbai', '9876543211', 30),
(3, 'Rahul Verma', 'Pune', '9876543212', 38),
(4, 'Sneha Iyer', 'Delhi', '9876543213', 28),
(5, 'Vikas Singh', 'Pune', '9876543214', 45);

-- Insert data into Branch
INSERT INTO Branch VALUES
(101, 'Pune Main', 'Pune'),
(102, 'Mumbai Central', 'Mumbai'),
(103, 'Delhi Hub', 'Delhi');

-- Insert data into Account
INSERT INTO Account VALUES
(1001, 101, 1, '2022-01-10', 'Saving Account', 50000),
(1002, 102, 2, '2021-05-15', 'Current Account', 30000),
(1003, 101, 3, '2023-03-20', 'Saving Account', 20000),
(1004, 103, 4, '2020-07-11', 'Saving Account', 15000),
(1005, 101, 5, '2019-09-25', 'Current Account', 80000);

-- 1. Add Email_Address column
ALTER TABLE Customer
ADD Email_Address VARCHAR(100);

-- 2. Rename Email_Address to Email_ID
ALTER TABLE Customer
CHANGE Email_Address Email_ID VARCHAR(100);

-- 3. Customer with highest balance
SELECT c.*, a.Balance
FROM Customer c
JOIN Account a ON c.CustID = a.CustID
WHERE a.Balance = (SELECT MAX(Balance) FROM Account);

-- 4. Customer with lowest balance in Saving Account
SELECT c.*, a.Balance
FROM Customer c
JOIN Account a ON c.CustID = a.CustID
WHERE a.Account_type = 'Saving Account'
AND a.Balance = (
    SELECT MIN(Balance)
    FROM Account
    WHERE Account_type = 'Saving Account'
);

-- 5. Customers living in Pune and age > 35
SELECT *
FROM Customer
WHERE Cust_Address = 'Pune' AND Age > 35;

-- 6. CustID, Name, Age in ascending order of age
SELECT CustID, Name, Age
FROM Customer
ORDER BY Age ASC;

-- 7. Name and Branch ID grouped by Account_type
SELECT a.Account_type, c.Name, a.Branch_ID
FROM Customer c
JOIN Account a ON c.CustID = a.CustID
GROUP BY a.Account_type, c.Name, a.Branch_ID;