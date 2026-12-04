--Count all customers.
SELECT COUNT(*) AS TotalCustomers
FROM Customers

--Count customers by county.
SELECT
	FirstName,
	County,
	COUNT(*) OVER (PARTITION BY County) AS CountyCustomer 
FROM Customers

---Count customers by gender
SELECT
	Gender,
	COUNT(*)  AS GenderCustomer
FROM Customers
GROUP BY Gender

--Count customers by customer segment.
SELECT
CustomerSegment,
COUNT(*) AS NUMBERCUSTOMER
FROM Customers
GROUP BY CustomerSegment

---Calculate total balances across all accounts
SELECT
AccountType,
SUM(CurrentBalance) AS TotalBalance
FROM Accounts
GROUP BY AccountType

-- Calculate average account balance
SELECT
AVG (CurrentBalance) AS AVERAGEBALANCE
FROM Accounts

--Find the minimum and maximum account balance.
SELECT 
MIN (CurrentBalance) AS SMALLBALANCE,
Max (CurrentBalance) AS BIGBALANCE
FROM Accounts

-- Count accounts by account type
SELECT
AccountType,
COUNT(*) AS Numberofaccounts
FROM Accounts
GROUP BY AccountType

-- Count accounts by account status.
SELECT
AccountStatus,
COUNT(*) AS Number
FROM Accounts
GROUP BY AccountStatus

---Count successful, failed and pending transactions.
SELECT
TransactionStatus,
Count(transactionStatus) AS NUMBER
FROM Transactions
GROUP BY TransactionStatus

----Calculate total loan applications.
SELECT COUNT(*) AS TOTAL
FROM LoanApplications

---Calculate total loan value requested
SELECT 
SUM(LoanAmount) AS TOTAL
FROM LoanApplications

--Calculate average loan amount by loan purpose.
SELECT 
LoanPurpose,
AVG (LoanAmount)AS AvLoan 
FROM LoanApplications
GROUP BY LoanPurpose

--- Display each account with customer full name.
SELECT
c.FirstName,
c.LastName,
a.AccountStatus,
a.CurrentBalance
FROM Customers AS c
LEFT JOIN Accounts AS a
ON c.CustomerID = a.CustomerID

---Display each account with its branch name and county
SELECT
	a.AccountID,
	b.BranchName,
	b.County
FROM Accounts AS a
LEFT JOIN Branches AS b
ON a. BranchID = b.BranchID