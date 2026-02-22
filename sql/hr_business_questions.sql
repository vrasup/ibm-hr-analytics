-- ================================================
-- IBM HR Analytics — Business Questions
-- Database: hr_analytics
-- Table: hr_employee
-- Author: Vidhya Rasu
-- Date: 2026
-- ================================================

USE hr_analytics;

-- ================================================
-- Q1: Overall Company Attrition Rate (Baseline)
-- ================================================
SELECT 
	COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS attrition_rate_pct
FROM hr_employee;

-- ================================================
-- Q2: Attrition Rate by Department
--     (Best retention = lowest attrition_rate_pct)
-- ================================================
SELECT
	Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS attrition_rate_pct
FROM hr_employee
GROUP BY Department
ORDER BY attrition_rate_pct DESC;

-- ================================================
-- Q3: Overtime vs Attrition
--     (Strongest signal from heatmap: +0.25)
-- ================================================
SELECT
	OverTime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_employee
GROUP BY OverTime
ORDER BY attrition_rate_pct DESC;

-- ================================================
-- Q4: Attrition by Job Level
-- ================================================
SELECT
	JobLevel,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pc
FROM hr_employee
GROUP BY JobLevel
ORDER BY JobLevel;

-- ================================================
-- Q5: Average Monthly Income — Left vs Stayed
-- ================================================
SELECT
	Attrition,
    ROUND(AVG(MonthlyIncome), 2) AS avg_monthly_income,
    ROUND(MIN(MonthlyIncome), 2) AS min_income,
    ROUND(MAX(MonthlyIncome), 2) AS max_income
FROM hr_employee
GROUP BY Attrition
ORDER BY Attrition;

-- ================================================
-- Q6: Attrition by Age Group
-- ================================================
SELECT 
	CASE
		WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN Age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
        END AS age_group,
		COUNT(*) AS total_employees,
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
        ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
	FROM hr_employee
    GROUP BY age_group
    ORDER BY attrition_rate_pct DESC;
    
-- ================================================
-- Q7: Stock Options vs Attrition
-- ================================================
SELECT
	StockOptionLevel,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) *100.0 / COUNT(*),2) AS attrition_rate_pct
FROM hr_employee
GROUP BY StockOptionLevel
ORDER BY StockOptionLevel;

-- ================================================
-- Q8: Attrition by Job Role
-- ================================================
SELECT
	JobRole,
    COUNT(*) AS total_employeees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_employee
GROUP BY JobRole
ORDER BY attrition_rate_pct DESC;

-- ================================================
-- Q9: Job Satisfaction vs Attrition
-- ================================================
SELECT
	JobSatisfaction,
    CASE JobSatisfaction
		WHEN 1 THEN 'Low'
        WHEN 2 THEN 'Medium'
        WHEN 3 THEN 'High'
        WHEN 4 THEN 'Very High'
	END AS satisfaction_level,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_employee
GROUP BY JobSatisfaction, satisfaction_level
ORDER BY JobSatisfaction;

-- ================================================
-- Q10: Average Tenure — Left vs Stayed
-- ================================================
SELECT
	Attrition,
    ROUND(AVG(YearsAtCompany), 2) AS avg_years_at_company,
    ROUND(AVG(TotalWorkingYears), 2) AS avg_total_working_years,
    ROUND(AVG(YearsInCurrentRole), 2) AS avg_years_in_role
FROM hr_employee
GROUP BY Attrition;
    
    
	
    
