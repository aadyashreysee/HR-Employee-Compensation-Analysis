-- HR EMPLOYEE COMPENSATION ANALYSIS
-- Table name: employees
-- Dataset: 1,470 employee records

-- STEP 1: Check the table and records
PRAGMA table_info(employees);
SELECT * FROM employees LIMIT 10;

-- QUERY 1: Total number of employees
SELECT COUNT(*) AS Total_Employees
FROM employees;

-- QUERY 2: Overall monthly income
SELECT
    AVG(MonthlyIncome) AS Average_Monthly_Income,
    MIN(MonthlyIncome) AS Minimum_Monthly_Income,
    MAX(MonthlyIncome) AS Maximum_Monthly_Income
FROM employees;

-- QUERY 3: Department-wise average income and employee count
SELECT
    Department,
    COUNT(*) AS Employee_Count,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income
FROM employees
GROUP BY Department
ORDER BY Average_Monthly_Income DESC;

-- QUERY 4: Job role-wise average income and employee count
SELECT
    JobRole,
    COUNT(*) AS Employee_Count,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income
FROM employees
GROUP BY JobRole
ORDER BY Average_Monthly_Income DESC;

-- QUERY 5: Job level-wise average income and employee count
SELECT
    JobLevel,
    COUNT(*) AS Employee_Count,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income
FROM employees
GROUP BY JobLevel
ORDER BY JobLevel;

-- QUERY 6: Employees with more than 10 years of total work experience
SELECT
    EmployeeNumber,
    Age,
    JobRole,
    TotalWorkingYears,
    MonthlyIncome
FROM employees
WHERE TotalWorkingYears > 10
ORDER BY TotalWorkingYears DESC;

-- QUERY 7: Gender-wise average monthly income
SELECT
    Gender,
    COUNT(*) AS Employee_Count,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income
FROM employees
GROUP BY Gender;

-- QUERY 8: Business travel category-wise average monthly income
SELECT
    BusinessTravel,
    COUNT(*) AS Employee_Count,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income
FROM employees
GROUP BY BusinessTravel
ORDER BY Average_Monthly_Income DESC;

-- QUERY 9: Employees earning above the overall average monthly income
SELECT
    EmployeeNumber,
    Department,
    JobRole,
    JobLevel,
    MonthlyIncome
FROM employees
WHERE MonthlyIncome > (
    SELECT AVG(MonthlyIncome)
    FROM employees
)
ORDER BY MonthlyIncome DESC;

-- QUERY 10: Department and job role combined analysis
SELECT
    Department,
    JobRole,
    COUNT(*) AS Employee_Count,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income
FROM employees
GROUP BY Department, JobRole
ORDER BY Department, Average_Monthly_Income DESC;

-- QUERY 11: Employee details with compensation details
SELECT
    EmployeeNumber,
    Age,
    Gender,
    Department,
    JobRole,
    JobLevel,
    TotalWorkingYears,
    YearsAtCompany,
    MonthlyIncome
FROM employees
ORDER BY EmployeeNumber;

-- QUERY 12: Categorise employees into three monthly income groups
SELECT
    EmployeeNumber,
    MonthlyIncome,
    CASE
        WHEN MonthlyIncome < 5000 THEN 'Below 5000'
        WHEN MonthlyIncome <= 10000 THEN '5000 to 10000'
        ELSE 'Above 10000'
    END AS Income_Group
FROM employees
ORDER BY MonthlyIncome;

-- OPTIONAL: Count employees in each income group
SELECT
    CASE
        WHEN MonthlyIncome < 5000 THEN 'Below 5000'
        WHEN MonthlyIncome <= 10000 THEN '5000 to 10000'
        ELSE 'Above 10000'
    END AS Income_Group,
    COUNT(*) AS Employee_Count
FROM employees
GROUP BY Income_Group
ORDER BY MIN(MonthlyIncome);
