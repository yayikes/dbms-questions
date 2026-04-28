-- Create Customer Table
CREATE TABLE Customer (
    CustID INT PRIMARY KEY,
    Name VARCHAR(50),
    Cust_Address VARCHAR(100),
    Phone_no VARCHAR(15),
    Email_Address VARCHAR(50),
    Age INT
);

-- Create Branch Table
CREATE TABLE Branch (
    Branch_ID INT PRIMARY KEY,
    Branch_Name VARCHAR(50),
    Address VARCHAR(100)
);

-- Create Account Table
CREATE TABLE Account (
    Account_no INT PRIMARY KEY,
    Branch_ID INT,
    CustID INT,
    date_open DATE,
    Account_type VARCHAR(30),
    Balance DECIMAL(10,2),
    FOREIGN KEY (Branch_ID) REFERENCES Branch(Branch_ID),
    FOREIGN KEY (CustID) REFERENCES Customer(CustID)
);

-- Insert data into Customer
INSERT INTO Customer VALUES
(1, 'Amit', 'Pune', '9876543210', 'amit@gmail.com', 30),
(2, 'Riya', 'Mumbai', '9123456780', 'riya@gmail.com', 25),
(3, 'Ankit', 'Pune', '9988776655', 'ankit@gmail.com', 35),
(4, 'Neha', 'Delhi', '9090909090', 'neha@gmail.com', 28);

-- Insert data into Branch
INSERT INTO Branch VALUES
(101, 'Pune_Main', 'Pune'),
(102, 'Mumbai_Main', 'Mumbai');

-- Insert data into Account
INSERT INTO Account VALUES
(1001, 101, 1, '2022-01-01', 'Saving Account', 60000),
(1002, 102, 2, '2022-02-01', 'Current Account', 30000),
(1003, 101, 3, '2022-03-01', 'Saving Account', 80000),
(1004, 102, 4, '2022-04-01', 'Saving Account', 20000);

-- 1. Modify size of Email_Address to 20
ALTER TABLE Customer MODIFY Email_Address VARCHAR(20);

-- 2. Make Email_Address NOT NULL
ALTER TABLE Customer MODIFY Email_Address VARCHAR(20) NOT NULL;

-- 3. Total customers with balance > 50000
SELECT COUNT(DISTINCT c.CustID) AS Total_Customers
FROM Customer c
JOIN Account a ON c.CustID = a.CustID
WHERE a.Balance > 50000;

-- 4. Average balance for Saving Account
SELECT AVG(Balance) AS Avg_Balance
FROM Account
WHERE Account_type = 'Saving Account';

-- 5. Customer details living in Pune OR name starts with 'A'
SELECT *
FROM Customer
WHERE Cust_Address = 'Pune' OR Name LIKE 'A%';

-- 6. Create Saving_Account table from Account table
CREATE TABLE Saving_Account AS
SELECT Account_no, Branch_ID, CustID, date_open, Balance
FROM Account
WHERE Account_type = 'Saving Account';

-- 7. Customer details age-wise with balance >= 20000
SELECT c.*, a.Balance
FROM Customer c
JOIN Account a ON c.CustID = a.CustID
WHERE a.Balance >= 20000
ORDER BY c.Age;