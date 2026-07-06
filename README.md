# 💰 Personal Finance Management System | MySQL SQL Project

> **A relational database project built using MySQL that simulates a real-world Personal Finance Management System to track income, expenses, savings, loans, and financial health analytics using structured SQL queries and data modeling.**

![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql)
![SQL](https://img.shields.io/badge/SQL-Queries-CC2927)
![Data Modeling](https://img.shields.io/badge/Data-Modeling-Informational)
![Analytics](https://img.shields.io/badge/Finance-Analytics-success)
![ETL](https://img.shields.io/badge/Data-Processing-ff9800)

---

## 📖 Project Overview

Managing personal finances efficiently is essential for understanding income flow, controlling expenses, improving savings habits, and reducing financial risk. However, financial information is often scattered across multiple sources, making analysis difficult.

The **Personal Finance Management System** is a **MySQL-based relational database project** that simulates a complete financial tracking platform. It organizes user financial data into normalized tables and enables meaningful financial analysis through SQL.

This project demonstrates database design, data modeling, SQL querying, and analytical thinking by transforming raw financial records into actionable business insights.

---

## 🎯 Project Objectives

- Design a normalized relational database
- Track income, expenses, savings, and loans
- Perform financial analytics using SQL
- Analyze user financial behavior
- Calculate financial KPIs
- Demonstrate advanced SQL concepts
- Build a portfolio-ready SQL project

---

## ✨ Key Features

### 👤 Customer Management

- Store customer demographic details
- Track employment status and profession
- Record education and regional information
- Maintain unique customer identification

---

### 💸 Financial Records

- Monthly income tracking
- Monthly expense tracking
- Monthly savings tracking
- Time-based financial records
- Yearly and monthly analysis

---

### 🏦 Loan Management

- Store multiple loan types
- Track loan amount
- EMI calculation
- Interest rate monitoring
- Loan duration analysis

---

### 📊 Financial Analytics

- Debt-to-Income Ratio
- Savings-to-Income Ratio
- Credit Score Analysis
- Financial Risk Segmentation
- User Financial Health Evaluation

---

### 📈 SQL Analytics Layer

- Aggregate Analysis
- Multi-table Joins
- Time-Series Analysis
- Window Functions
- CTEs
- Subqueries
- Ranking Functions
- Financial KPI Calculations

---

## 🏗️ Database Architecture

```text
            Customers
                │
                ▼
      Financial Records
                │
                ▼
             Loans
                │
                ▼
      Financial Analytics
                │
                ▼
         SQL Query Layer
```

---

## 📌 Database Schema

## Customers Table

| Column | Description |
|---------|-------------|
| user_id | Unique customer identifier |
| age | Customer age |
| gender | Gender |
| education | Education level |
| employment_status | Employment status |
| job_title | Profession |
| region | Region |

---

### Financial Records Table

| Column | Description |
|---------|-------------|
| record_id | Record ID |
| user_id | Customer ID |
| income | Monthly income |
| expenses | Monthly expenses |
| savings | Monthly savings |
| record_date | Financial record date |
| month | Month |
| year | Year |

---

### Loans Table

| Column | Description |
|---------|-------------|
| loan_id | Loan ID |
| user_id | Customer ID |
| loan_type | Loan category |
| loan_amount | Loan amount |
| monthly_emi | Monthly EMI |
| interest_rate | Interest rate |
| loan_term | Loan duration |

---

### Analytics Table

| Column | Description |
|---------|-------------|
| analytics_id | Analytics ID |
| user_id | Customer ID |
| debt_income_ratio | Debt-to-income ratio |
| savings_income_ratio | Savings-to-income ratio |
| credit_score | Credit score |

---

## Technology Stack

| Category | Technology |
|----------|------------|
| Database | MySQL |
| Language | SQL |
| Modeling | Relational Database Design |
| IDE | MySQL Workbench |
| Version Control | Git & GitHub |

---

## SQL Concepts Used

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- Aggregate Functions
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- CASE Statements
- Views
- Data Cleaning
- Data Transformation

---

## Business Insights

- Users with stable employment generally have higher savings ratios.
- Higher loan amounts tend to reduce overall financial health.
- Debt-to-income ratio effectively identifies financially risky customers.
- Savings patterns vary significantly across regions.
- Income growth positively impacts credit score trends.
- Monthly expense trends help identify spending behavior.

---

## Project Structure

```text
Personal-Finance-SQL-Project/
│
├── dataset/
│   ├── customers.csv
│   ├── financial_records.csv
│   └── loans.csv
│
├── sql/
│   ├── schema.sql
│   ├── data_insertion.sql
│   └── analysis_queries.sql
│
├── reports/
│   └── insights.md
│
├── README.md
└── LICENSE
```

---

## 🚀 Getting Started

### Clone the Repository

```bash
git clone https://github.com/pranjalsalvi/Personal-Finance-SQL-Project.git
```

```bash
cd Personal-Finance-SQL-Project
```

---

### Create Database

```sql
CREATE DATABASE personal_finance;
USE personal_finance;
```

---

### Import Database Schema

```sql
source sql/schema.sql;
```

---

### Insert Data

```sql
source sql/data_insertion.sql;
```

---

### Run Analysis Queries

```sql
source sql/analysis_queries.sql;
```

---

## Example Analysis

This project includes SQL queries to answer questions such as:

- Total income by region
- Highest spending customers
- Monthly savings trends
- Top borrowers
- Loan distribution
- Average credit score
- Debt-to-income rankings
- Financial health segmentation
- Year-over-year income growth
- Regional financial comparison

---

## 💡 Project Highlights

- ✅ Real-world finance database
- ✅ Fully normalized relational schema
- ✅ Advanced SQL analytics
- ✅ KPI calculations
- ✅ Business-focused insights
- ✅ Resume-ready project
- ✅ Recruiter-friendly documentation

---

## 📌 Applications

This project can be extended for:

- Banking Analytics
- Personal Finance Applications
- Loan Risk Assessment
- Credit Score Analysis
- Financial Reporting Systems
- Business Intelligence Dashboards
- Data Analytics Portfolio

---

## 🚀 Future Enhancements

- Power BI Dashboard
- Tableau Dashboard
- Python + Pandas Integration
- Automated ETL Pipeline
- Stored Procedures
- SQL Triggers
- User Authentication
- Role-Based Access Control
- Cloud Deployment (AWS / Azure)
- REST API Integration

---

## 👨‍💻 About Me

**Pranjal Salvi**

**Aspiring Data Analyst | SQL | Python | Data Analytics | Data Science**

### 🌐 Connect with Me

- **GitHub:** https://github.com/pranjalsalvi
- **LinkedIn:** https://www.linkedin.com/in/pranjal-salvi-380732227/

---

## ⭐ Support

If you found this project helpful:

- ⭐ Star this repository
- 🍴 Fork it
- 📢 Share it with others

---

# 📜 License

This project is licensed under the **MIT License**.

---

## 🚀 Thank You for Visiting!

If you enjoyed exploring this project, feel free to connect with me on GitHub and LinkedIn. Feedback and contributions are always welcome!
