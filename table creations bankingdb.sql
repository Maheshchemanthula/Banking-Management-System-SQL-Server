
CREATE DATABASE BankingDB
GO

USE BankingDB
GO

------ Creating tables


-- 1. Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Gender VARCHAR(10),
    DOB DATE,
    Phone VARCHAR(15),
    City VARCHAR(50),
    Email VARCHAR(100)
)

-- 2. Branches
CREATE TABLE Branches (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100),
    City VARCHAR(50)
)

-- 3. Accounts
CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    BranchID INT,
    AccountType VARCHAR(30),
    Balance DECIMAL(12,2),
    OpenDate DATE,
    AccountStatus VARCHAR(20),
    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
        
)

-- 4. Transactions
CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    TransactionDate DATETIME,
    TransactionType VARCHAR(30),
    Amount DECIMAL(12,2),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
       
)

-- 5. Loans
CREATE TABLE Loans (
    LoanID INT PRIMARY KEY,
    CustomerID INT,
    LoanType VARCHAR(50),
    LoanAmount DECIMAL(12,2),
    InterestRate DECIMAL(5,2),
    LoanStatus VARCHAR(30),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
        
)

-- 6. Employees
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    BranchID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
     
)

-- 7. Beneficiaries
CREATE TABLE Beneficiaries (
    BeneficiaryID INT PRIMARY KEY,
    CustomerID INT,
    BeneficiaryName VARCHAR(100),
    BankAccountNumber VARCHAR(30),
    BankName VARCHAR(100),
    FOREIGN KEY (CustomerID)  REFERENCES Customers(CustomerID)
       
)
