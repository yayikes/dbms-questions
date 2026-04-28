-- 1. CREATE TABLES WITH REFERENTIAL INTEGRITY

CREATE TABLE Customer (
    CustID INT PRIMARY KEY,
    Name VARCHAR(100),
    Cust_Address VARCHAR(200),
    Phone_no VARCHAR(15),
    Email_ID VARCHAR(100),
    Age INT
);

CREATE TABLE Branch (
    Branch_ID INT PRIMARY KEY,
    Branch_Name VARCHAR(100),
    Address VARCHAR(200)
);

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

-- INSERT SAMPLE DATA

INSERT INTO Customer VALUES
(1, 'Amit Sharma', 'Pune', '9876543210', 'amit@gmail.com', 30),
(2, 'Neha Patil', 'Mumbai', '9123456780', 'neha@gmail.com', 50),
(3, 'Rahul Verma', 'Delhi', '9988776655', 'rahul@gmail.com', 40);

INSERT INTO Branch VALUES
(101, 'Pune Branch', 'Pune'),
(102, 'Mumbai Branch', 'Mumbai');

INSERT INTO Account VALUES
(1001, 101, 1, '2020-01-10', 'Savings', 50000),
(1002, 102, 2, '2019-03-15', 'Current', 75000),
(1003, 101, 3, '2021-07-20', 'Savings', 30000);

-- 3. CREATE INDEX ON PRIMARY KEY COLUMN OF ACCOUNT

CREATE INDEX idx_account_pk ON Account(Account_no);

-- 4. CREATE VIEW FOR CUSTOMERS WITH AGE < 45

CREATE VIEW Customer_Info AS
SELECT CustID, Name, Cust_Address, Phone_no, Email_ID, Age
FROM Customer
WHERE Age < 45;

-- 5. UPDATE THROUGH VIEW (sets date_open for related accounts)

UPDATE Account
SET date_open = TO_DATE('16-04-2017', 'DD-MM-YYYY')
WHERE CustID IN (SELECT CustID FROM Customer_Info);

-- 6. CREATE SEQUENCE ON BRANCH TABLE

CREATE SEQUENCE Branch_seq
START WITH 103
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- 7. CREATE SYNONYM FOR BRANCH TABLE

CREATE SYNONYM Branch_info FOR Branch;