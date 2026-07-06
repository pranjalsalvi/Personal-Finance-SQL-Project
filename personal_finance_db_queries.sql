CREATE DATABASE personal_finance_db;
USE personal_finance_db;

-- Create Customers Table
CREATE TABLE customers (
    user_id VARCHAR(10) PRIMARY KEY,
    age INT NOT NULL,
    gender VARCHAR(20),
    education_level VARCHAR(50),
    employment_status VARCHAR(50),
    job_title VARCHAR(100),
    region VARCHAR(50)
);

-- Create Financial Records Table
CREATE TABLE financial_records (
    finance_id INT PRIMARY KEY,
    user_id VARCHAR(10),
    monthly_income_usd DECIMAL(12,2),
    monthly_expenses_usd DECIMAL(12,2),
    savings_usd DECIMAL(15,2),
    credit_score INT,
    debt_to_income_ratio DECIMAL(5,2),
    savings_to_income_ratio DECIMAL(5,2),

    CONSTRAINT fk_finance_customer
    FOREIGN KEY (user_id)
    REFERENCES customers(user_id)
);

-- Create Loans Table
CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    user_id VARCHAR(10),
    has_loan VARCHAR(10),
    loan_type VARCHAR(50),
    loan_amount_usd DECIMAL(15,2),
    loan_term_months INT,
    monthly_emi_usd DECIMAL(12,2),
    loan_interest_rate_pct DECIMAL(5,2),

    CONSTRAINT fk_loan_customer
    FOREIGN KEY (user_id)
    REFERENCES customers(user_id)
);

-- Create Date Dimension Table
CREATE TABLE date_dimension (
    date_id INT PRIMARY KEY,
    record_date DATE,
    year INT,
    month INT,
    month_name VARCHAR(20),
    quarter INT
);
 
-- Create Fact Finance Table
CREATE TABLE fact_finance (
    fact_id INT PRIMARY KEY,

    user_id VARCHAR(10),

    finance_id INT,

    loan_id INT,

    date_id INT,

    CONSTRAINT fk_fact_customer
        FOREIGN KEY (user_id)
        REFERENCES customers(user_id),

    CONSTRAINT fk_fact_finance
        FOREIGN KEY (finance_id)
        REFERENCES financial_records(finance_id),

    CONSTRAINT fk_fact_loan
        FOREIGN KEY (loan_id)
        REFERENCES loans(loan_id),

    CONSTRAINT fk_fact_date
        FOREIGN KEY (date_id)
        REFERENCES date_dimension(date_id)
); 

SHOW TABLES;

-- Q1. Display all customers
SELECT *
FROM customers;

-- Q2. Show user id, age and job title.
SELECT user_id,
       age,
       job_title
FROM customers;

-- Q3. List all customers from a particular region.
SELECT *
FROM customers
WHERE region = 'West';

-- Q4. Find customers whose age is greater than 30.
SELECT *
FROM customers
WHERE age > 30;

-- Q5. Show all customers having a credit score above 700.
SELECT user_id,
       credit_score
FROM financial_records
WHERE credit_score > 700;

-- Q6. Find customers having a loan.
SELECT *
FROM loans
WHERE has_loan = 'Yes';

-- Q7. Display all personal loan holders.
SELECT *
FROM loans
WHERE loan_type = 'Personal';

-- Q8. Sort customers by monthly income (highest first).
SELECT user_id,
       monthly_income_usd
FROM financial_records
ORDER BY monthly_income_usd DESC;

-- Q9. Display top 10 highest income users.
SELECT *
FROM financial_records
ORDER BY monthly_income_usd DESC
LIMIT 10;

-- Q10. Count total customers.
SELECT COUNT(*) AS total_customers
FROM customers;

-- Q11. Find average monthly income.
SELECT AVG(monthly_income_usd) AS average_income
FROM financial_records;

-- Q12. Find total savings.
SELECT SUM(savings_usd) AS total_savings
FROM financial_records;

-- Q13. Find highest and lowest income.
SELECT
MAX(monthly_income_usd) AS highest_income,
MIN(monthly_income_usd) AS lowest_income
FROM financial_records;

-- Q14. Count customers by gender.
SELECT gender,
COUNT(*) AS total_customers
FROM customers
GROUP BY gender;

-- Q15. Count customers by employment status.
SELECT employment_status,
COUNT(*) AS total_people
FROM customers
GROUP BY employment_status;

-- Q16. Average income by region.
SELECT c.region,
AVG(f.monthly_income_usd) AS average_income
FROM customers c
JOIN financial_records f
ON c.user_id=f.user_id
GROUP BY c.region;

-- Q17. Total loan amount by loan type.
SELECT loan_type,
SUM(loan_amount_usd) AS total_loan
FROM loans
GROUP BY loan_type;

-- Q18. Show users with income greater than 5000.
SELECT user_id,
monthly_income_usd
FROM financial_records
WHERE monthly_income_usd > 5000;

-- Q19. Find customers whose savings exceed expenses.
SELECT user_id,
monthly_expenses_usd,
savings_usd
FROM financial_records
WHERE savings_usd > monthly_expenses_usd;

-- Q20. Find users with credit score between 650 and 800.
SELECT *
FROM financial_records
WHERE credit_score BETWEEN 650 AND 800;

-- JOINS
-- Q21. Display customer name details with income.
SELECT
c.user_id,
c.job_title,
f.monthly_income_usd
FROM customers c
JOIN financial_records f
ON c.user_id=f.user_id;

-- Q22. Show customer loan details.
SELECT
c.user_id,
c.region,
l.loan_type,
l.loan_amount_usd
FROM customers c
JOIN loans l
ON c.user_id=l.user_id;

-- Q23. Show customer income and loan together.
SELECT
c.user_id,
f.monthly_income_usd,
l.loan_amount_usd
FROM customers c
JOIN financial_records f
ON c.user_id=f.user_id
JOIN loans l
ON c.user_id=l.user_id;

-- Q24. Show complete finance report.
SELECT
c.user_id,
c.region,
f.monthly_income_usd,
f.monthly_expenses_usd,
f.savings_usd,
l.loan_type,
l.loan_amount_usd
FROM customers c
JOIN financial_records f
ON c.user_id=f.user_id
JOIN loans l
ON c.user_id=l.user_id;

-- GROUP BY + HAVING
-- Q25. Regions having more than 20 customers.
SELECT
region,
COUNT(*) AS total_people
FROM customers
GROUP BY region
HAVING COUNT(*)>20;

-- Q26. Loan types whose total loan exceeds 1 million.
SELECT
loan_type,
SUM(loan_amount_usd) total_amount
FROM loans
GROUP BY loan_type
HAVING SUM(loan_amount_usd)>1000000;

-- Q27. Average income by employment status above 4000.
SELECT
c.employment_status,
AVG(f.monthly_income_usd) avg_income
FROM customers c
JOIN financial_records f
ON c.user_id=f.user_id
GROUP BY c.employment_status
HAVING AVG(f.monthly_income_usd)>4000;

-- SUBQUERIES
-- Q28. Find users earning above average income.
SELECT *
FROM financial_records
WHERE monthly_income_usd >
(
SELECT AVG(monthly_income_usd)
FROM financial_records
);

-- Q29. Find customers having highest savings.
SELECT *
FROM financial_records
WHERE savings_usd=
(
SELECT MAX(savings_usd)
FROM financial_records
);

-- Q30. Find customers having lowest credit score.
SELECT *
FROM financial_records
WHERE credit_score=
(
SELECT MIN(credit_score)
FROM financial_records
);

-- CTE
-- Q31. Display customers whose income is above average using CTE.
WITH AvgIncome AS
(
SELECT AVG(monthly_income_usd) avg_income
FROM financial_records
)
SELECT *
FROM financial_records
WHERE monthly_income_usd>
(
SELECT avg_income
FROM AvgIncome
);

-- Q32. Find high saving customers using CTE.
WITH SavingData AS
(
SELECT
user_id,
savings_usd
FROM financial_records
)
SELECT *
FROM SavingData
WHERE savings_usd>10000;

-- WINDOW FUNCTIONS
-- Q33. Rank customers by income.
SELECT
user_id,
monthly_income_usd,
RANK() OVER(ORDER BY monthly_income_usd DESC) income_rank
FROM financial_records;

-- Q34. Dense Rank by savings.
SELECT
user_id,
savings_usd,
DENSE_RANK() OVER(ORDER BY savings_usd DESC) saving_rank
FROM financial_records;

-- Q35. Row Number by income.
SELECT
user_id,
monthly_income_usd,
ROW_NUMBER() OVER(ORDER BY monthly_income_usd DESC) row_num
FROM financial_records;

-- Q36. Running total of savings.
SELECT
user_id,
savings_usd,
SUM(savings_usd)
OVER(ORDER BY user_id) running_total
FROM financial_records;

-- Q37. Top 5 highest income customers.
SELECT *
FROM
(
SELECT
user_id,
monthly_income_usd,
RANK() OVER(ORDER BY monthly_income_usd DESC) rnk
FROM financial_records
)t
WHERE rnk<=5;

-- Q38. Region-wise highest income customer.
SELECT *
FROM
(
SELECT
c.region,
f.user_id,
f.monthly_income_usd,
ROW_NUMBER() OVER
(PARTITION BY c.region
ORDER BY f.monthly_income_usd DESC) rn
FROM customers c
JOIN financial_records f
ON c.user_id=f.user_id
)x
WHERE rn=1;

-- Q39. Find users whose EMI is greater than 30% of income.
SELECT
f.user_id,
f.monthly_income_usd,
l.monthly_emi_usd
FROM financial_records f
JOIN loans l
ON f.user_id=l.user_id
WHERE l.monthly_emi_usd >
(f.monthly_income_usd*0.30);

-- Q40. Calculate monthly savings percentage.
SELECT
user_id,
monthly_income_usd,
savings_usd,
ROUND((savings_usd/monthly_income_usd)*100,2)
AS savings_percentage
FROM financial_records;

-- VIEW
-- Q41. Create a finance summary view.
CREATE VIEW finance_summary AS
SELECT
c.user_id,
c.region,
f.monthly_income_usd,
f.monthly_expenses_usd,
f.savings_usd,
l.loan_type,
l.loan_amount_usd
FROM customers c
JOIN financial_records f
ON c.user_id=f.user_id
JOIN loans l
ON c.user_id=l.user_id;

-- STORED PROCEDURE
-- Q43. Display customer finance details using user id.
DELIMITER $$
CREATE PROCEDURE GetCustomerFinance
(
IN p_user_id VARCHAR(10)
)
BEGIN
SELECT
c.user_id,
c.region,
f.monthly_income_usd,
f.monthly_expenses_usd,
f.savings_usd,
l.loan_type,
l.loan_amount_usd
FROM customers c
JOIN financial_records f
ON c.user_id=f.user_id
JOIN loans l
ON c.user_id=l.user_id
WHERE c.user_id=p_user_id;
END $$
DELIMITER ;

-- TRIGGER
-- Q44. Prevent negative income.
DELIMITER $$
CREATE TRIGGER check_income
BEFORE INSERT
ON financial_records
FOR EACH ROW
BEGIN
IF NEW.monthly_income_usd < 0 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Income cannot be negative';
END IF;
END $$
DELIMITER ;