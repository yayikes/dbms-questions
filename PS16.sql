-- 1. CREATE TABLES WITH REFERENTIAL INTEGRITY

CREATE TABLE Customer (
    CustID INT PRIMARY KEY,
    Name VARCHAR(50),
    Cust_Address VARCHAR(100),
    Phone_no VARCHAR(15),
    Email_ID VARCHAR(50),
    Age INT
);

CREATE TABLE Branch (
    Branch_ID INT PRIMARY KEY,
    Branch_Name VARCHAR(50),
    Address VARCHAR(100)
);

CREATE TABLE Account (
    Account_no INT PRIMARY KEY,
    Branch_ID INT,
    CustID INT,
    open_date DATE,
    Account_type VARCHAR(20),
    Balance DECIMAL(10,2),
    FOREIGN KEY (Branch_ID) REFERENCES Branch(Branch_ID),
    FOREIGN KEY (CustID) REFERENCES Customer(CustID)
);

-- 2. INSERT SAMPLE DATA

INSERT INTO Customer VALUES
(101, 'Amit', 'Mumbai', '9876543210', 'amit@gmail.com', 30),
(102, 'Neha', 'Delhi', '9876543211', 'neha@gmail.com', 28),
(103, 'Raj', 'Nagpur', '9876543212', 'raj@gmail.com', 35);

INSERT INTO Branch VALUES
(1, 'Pune Main', 'Pune'),
(2, 'Mumbai Central', 'Mumbai');

INSERT INTO Account VALUES
(1001, 1, 101, '2018-08-16', 'Saving', 50000),
(1002, 2, 102, '2018-02-16', 'Loan', 200000),
(1003, 1, 103, '2018-08-16', 'Saving', 75000);

-- 3. CREATE VIEW: SAVING ACCOUNT

CREATE VIEW Saving_Account AS
SELECT c.*, a.open_date
FROM Customer c
JOIN Account a ON c.CustID = a.CustID
WHERE a.Account_type = 'Saving'
AND a.open_date = '2018-08-16';

-- 4. UPDATE VIEW

UPDATE Saving_Account
SET Cust_Address = 'Pune'
WHERE CustID = 103;

-- 5. CREATE VIEW: LOAN ACCOUNT

CREATE VIEW Loan_Account AS
SELECT c.*, a.open_date
FROM Customer c
JOIN Account a ON c.CustID = a.CustID
WHERE a.Account_type = 'Loan'
AND a.open_date = '2018-02-16';

-- 6. INDEX ON CUSTOMER PRIMARY KEY

CREATE INDEX idx_customer_id ON Customer(CustID);

-- 7. INDEX ON BRANCH PRIMARY KEY

CREATE INDEX idx_branch_id ON Branch(Branch_ID);

-- 8. SEQUENCE (USING AUTO_INCREMENT IN MYSQL)

ALTER TABLE Customer MODIFY CustID INT AUTO_INCREMENT;

-- 9. SYNONYM (NOT SUPPORTED IN MYSQL → USE VIEW AS ALTERNATIVE)

CREATE VIEW Cust_info AS
SELECT * FROM Branch;