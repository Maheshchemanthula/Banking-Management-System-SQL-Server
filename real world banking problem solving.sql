use bankingdb
go

select * from customers
select * from branches
select * from accounts
select * from transactions
select * from loans
select * from employees
select * from Beneficiaries

------ Display customers with their account details
select c.customerid,
       c.customername,
	   a.accountid,
	   a.accounttype,
	   a.balance,
	   a.accountstatus
	 from customers as c inner join accounts as a
     on c.customerid=a.customerid
	   
      --Find customers having more than one bank account

select c.customerid,c.customername ,count(a.accountid) as bankaccounts
       from customers as c 
	   join accounts as a
	   on c.customerid=a.customerid
	   group by c.customerid,c.customername having count(a.accountid)>1


	   ---Find the highest account balance

	select top 1 c.CustomerName,a.accountid,a.Balance from accounts as a 
	               join customers as c
				   on a.CustomerID=c.CustomerID
	               order by balance desc

				----Find the second-highest account balance

		select top 1 c.CustomerName,a.accountid,a.Balance from accounts as a 
	               join customers as c
				   on a.CustomerID=c.CustomerID
				   where a.Balance<(select max(balance) from accounts)
	               order by balance desc

	----------Calculate total deposits and withdrawals

	select transactiontype,
	       sum(amount) as totalAmmounts
		    from transactions
			group by TransactionType


     --Find customers who have not made any transactions

	select c.* from Customers as c
	           join Accounts as a
			   on c.CustomerID=a.CustomerID
			   left join transactions as t
			   on t.AccountID=a.AccountID
			   where t.TransactionID is null

	---Find branch-wise total account balance

	select b.branchname,
	       sum(a.balance) as [total account balance]
		   from branches as b
		   join Accounts as a
		   on b.BranchID=a.BranchID
		   group by b.BranchName

		   ----Find approved loans for each customer
  select c.customerid,
         c.customername,
		 sum(l.LoanAmount) as ApprovedLoans
		 from Customers as c
		 join Loans as l
		 on c.CustomerID=l.CustomerID
		 where l.LoanStatus='approved'
		 group by c.CustomerID,c.CustomerName

    -----Query 9: Rank customers based on account balance
SELECT
    C.CustomerName,
    A.Balance,
    DENSE_RANK() OVER (ORDER BY A.Balance DESC) AS BalanceRank
      FROM Customers C
      JOIN Accounts A
      ON C.CustomerID = A.CustomerID;

	  --Calculate month-wise transaction totals

select year(transactiondate)as transactionyear,
       month(transactiondate) transactionmonth,
	   TransactionType,
	   sum(amount) as totalamount
              from transactions
			  group by year(transactiondate),month(transactiondate),TransactionType
			  order by transactionyear,transactionmonth


	/*Scenario: Whenever a deposit is inserted into the Transactions table, automatically increase the account balance. 
	Whenever a withdrawal is inserted, decrease the account balance.*/

create trigger accountbalanace_update 
   on transactions for insert
as
begin

update a set a.balance=a.balance +
                        case when i.transactiontype='deposit' then i.amount
						 when i.transactiontype='withdrawal' then -i.amount end
						from accounts as a 
						join inserted as i
						on a.accountid=i.accountid
end

-- making transaction  
select * from accounts
INSERT INTO Transactions VALUES
(16,1001,'2025-01-05 10:00','Deposit',50)

select * from accounts
