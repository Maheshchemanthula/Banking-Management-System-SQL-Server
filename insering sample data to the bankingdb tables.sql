
use BankingDB
go




 ---Inserting  sample data

----for customer table
INSERT INTO Customers VALUES
(1,'Rahul Sharma','Male','1995-05-10','9876543210','Hyderabad','rahul@gmail.com'),
(2,'Priya Reddy','Female','1998-08-15','9876543211','Bangalore','priya@gmail.com'),
(3,'Arjun Kumar','Male','1992-03-20','9876543212','Chennai','arjun@gmail.com'),
(4,'Sneha Rao','Female','1996-11-25','9876543213','Hyderabad','sneha@gmail.com'),
(5,'Kiran Kumar','Male','1994-01-12','9876543214','Kurnool','kiran@gmail.com'),
(6,'Divya Sharma','Female','1999-07-18','9876543215','Bangalore','divya@gmail.com'),
(7,'Vijay Reddy','Male','1991-09-22','9876543216','Chennai','vijay@gmail.com'),
(8,'Anjali Rao','Female','1997-04-10','9876543217','Kurnool','anjali@gmail.com'),
(9,'Ramesh Kumar','Male','1990-12-05','9876543218','Hyderabad','ramesh@gmail.com'),
(10,'Pooja Sharma','Female','2000-02-14','9876543219','Bangalore','pooja@gmail.com')

--for Branches

INSERT INTO Branches VALUES
(1,'Hyderabad Main Branch','Hyderabad'),
(2,'Bangalore Branch','Bangalore'),
(3,'Chennai Branch','Chennai'),
(4,'Kurnool Branch','Kurnool')

---for Accounts

INSERT INTO Accounts VALUES
(1001,1,1,'Savings',50000,'2022-01-10','Active'),
(1002,2,2,'Current',80000,'2022-02-15','Active'),
(1003,3,3,'Savings',35000,'2022-03-20','Active'),
(1004,4,1,'Savings',90000,'2022-04-05','Active'),
(1005,5,4,'Current',25000,'2022-05-12','Active'),
(1006,6,2,'Savings',65000,'2022-06-18','Active'),
(1007,7,3,'Savings',40000,'2022-07-22','Inactive'),
(1008,8,4,'Savings',75000,'2022-08-10','Active'),
(1009,9,1,'Current',120000,'2022-09-15','Active'),
(1010,10,2,'Savings',30000,'2022-10-01','Active'),
(1011,1,1,'Current',20000,'2023-01-15','Active'),
(1012,2,2,'Savings',45000,'2023-02-20','Active')

--for Transactions table

INSERT INTO Transactions VALUES
(1,1001,'2025-01-05 10:00','Deposit',10000),
(2,1001,'2025-01-10 11:00','Withdrawal',5000),
(3,1002,'2025-01-12 12:00','Deposit',20000),
(4,1003,'2025-02-05 09:30','Withdrawal',3000),
(5,1004,'2025-02-10 14:00','Deposit',15000),
(6,1005,'2025-03-15 10:30','Withdrawal',2000),
(7,1006,'2025-03-20 13:00','Deposit',12000),
(8,1007,'2025-04-05 15:00','Withdrawal',5000),
(9,1008,'2025-04-12 11:30','Deposit',18000),
(10,1009,'2025-05-10 10:00','Deposit',25000),
(11,1010,'2025-05-15 12:00','Withdrawal',4000),
(12,1011,'2025-06-01 09:00','Deposit',8000),
(13,1012,'2025-06-10 16:00','Withdrawal',6000),
(14,1001,'2025-07-05 10:00','Deposit',7000),
(15,1002,'2025-07-15 11:00','Withdrawal',10000)

---for Loans

INSERT INTO Loans VALUES
(1,1,'Home Loan',2500000,8.5,'Approved'),
(2,2,'Personal Loan',300000,11.5,'Approved'),
(3,3,'Car Loan',600000,9.0,'Approved'),
(4,4,'Home Loan',3500000,8.2,'Pending'),
(5,5,'Personal Loan',200000,12.0,'Approved'),
(6,6,'Education Loan',500000,7.5,'Approved'),
(7,7,'Car Loan',450000,9.5,'Rejected'),
(8,8,'Personal Loan',150000,11.0,'Pending'),
(9,9,'Home Loan',4000000,8.0,'Approved'),
(10,10,'Education Loan',300000,7.8,'Approved')

---for Employees table
 
INSERT INTO Employees VALUES
(1,'Amit Kumar',1,45000),
(2,'Suresh Reddy',2,50000),
(3,'Meena Rao',3,42000),
(4,'Ravi Kumar',4,38000),
(5,'Lakshmi Devi',1,48000)

----for Beneficiaries

INSERT INTO Beneficiaries VALUES
(1,1,'Priya Reddy','987654321001','ABC Bank'),
(2,1,'Arjun Kumar','987654321002','XYZ Bank'),
(3,2,'Rahul Sharma','987654321003','ABC Bank'),
(4,3,'Sneha Rao','987654321004','XYZ Bank'),
(5,4,'Kiran Kumar','987654321005','ABC Bank'),
(6,5,'Divya Sharma','987654321006','XYZ Bank'),
(7,6,'Vijay Reddy','987654321007','ABC Bank'),
(8,7,'Anjali Rao','987654321008','XYZ Bank'),
(9,8,'Ramesh Kumar','987654321009','ABC Bank'),
(10,9,'Pooja Sharma','987654321010','XYZ Bank')
 