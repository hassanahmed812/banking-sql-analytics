USE BankingAnalyticsLargePractice
SELECT *
FROM Customers

/*Display only FirstName, LastName and County*/

SELECT 
	FirstName,
	LasTName,
	County
FROM Customers

--Find customers from Kilifi.

SELECT*
FROM Customers
WHERE COUNTY = 'Kilifi'

--Find customers from Tana River.

SELECT *
FROM Customers
WHERE County = 'Tana River'

--Find all female customers
SELECT *
FROM Customers
WHERE Gender = 'F'

--Find all male customers.
SELECT *
FROM Customers
WHERE Gender = 'M'

-- Find customers in the SME segment
SELECT *
FROM Customers
WHERE CustomerSegment = 'SME'

--Find customers who joined during 2025.
SELECT *
FROM Customers
WHERE YEAR(DateJoined) = 2025

-- Display all active accounts.
SELECT*
FROM Accounts
WHERE AccountStatus ='Active'

-- Find all dormant accounts.
SELECT*
FROM Accounts
WHERE AccountStatus = 'dormant'

-- Find all closed accounts.
SELECT*
FROM Accounts
WHERE AccountStatus = 'Closed'

 --Find accounts with balances above KSh 500,000.
SELECT *
FROM Accounts
WHERE CurrentBalance > 500000

--Find transactions above KSh 100,000.
SELECT*
FROM Transactions
WHERE Amount > 100000

--Find failed transactions.
SELECT*
FROM Transactions
WHERE TransactionStatus = 'Failed'

-- Find pending transactions.
SELECT*
FROM Transactions
WHERE TransactionStatus = 'Pending'

 --Find all mobile transactions.
SELECT*
FROM Transactions
WHERE Channel = 'Mobile'

--Display customers alphabetically by surname.
SELECT *
FROM Customers
ORDER BY LastName ASC

--Display the 20 largest account balances
SELECT TOP 20*
FROM Accounts
ORDER BY CurrentBalance DESC

-- Find loans above KSh 500,000.
SELECT*
FROM LoanApplications
WHERE LoanAmount > 500000 

-- Find loan applications with status Pending
SELECT *
FROM LoanApplications
WHERE LoanStatus = 'Pending'