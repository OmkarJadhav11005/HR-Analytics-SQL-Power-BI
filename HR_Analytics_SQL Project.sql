Create Database HR_Analytics;
GO
Use HR_Analytics;
GO

Select COUNT(*) AS Total_Employees
From [dbo] . [WA_Fn-UseC_-HR-Employee-Attrition];

-- Total Columns
Select COUNT(*) AS Total_Columns
From INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 
'WA_Fn-UseC_-HR-Employee-Attrition';

-- Duplicates Employee
Select EmployeeNumber, COUNT(*) AS Duplicate_Count
From [dbo] . [WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;

-- Missing Value
Select
COUNT(*) AS Total_Rows,
COUNT(Age) AS Age_Count,
COUNT(Department) AS Department_Count,
COUNT(JobRole) AS JobRole_Count,
COUNT(MonthlyIncome) AS Salary_Count
From [dbo] . [WA_Fn-UseC_-HR-Employee-Attrition];

-- Overall Attrition Rate
Select COUNT(*) AS Total_Employees,

SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ELSE 0
END) AS Employees_Left,

SUM(CASE WHEN Attrition = 'No'
      THEN 1 ELSE 0
END) AS Active_Employees,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2)
    ) AS Attrition_Rate

From [dbo] . [WA_Fn-UseC_-HR-Employee-Attrition];

-- Department-Wise Attrition
Select Department,
       COUNT(*) AS Total_Employees,

SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ELSE 0
END) AS Employees_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2)
    ) AS Attrition_Rate

From [dbo] . [WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY Department
ORDER BY Attrition_Rate DESC;

-- Overtime Analysis
Select OverTime,
       COUNT(*) AS Total_Employees,

SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ELSE 0
END) AS Employees_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2)
    ) AS Attrition_Rate

From [dbo] . [WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY OverTime;

-- Job Role-Wise Attrition
Select JobRole,
       COUNT(*) AS Total_Employees,

SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ELSE 0
END) AS Employees_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2)
    ) AS Attrition_Rate

From [dbo] . [WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY JobRole
ORDER BY Attrition_Rate DESC;

-- Age Group Analysis
Select
     CASE
         WHEN Age < 25 THEN 'Under 25'
         WHEN Age BETWEEN 25 AND 34 THEN '25-34'
         WHEN Age BETWEEN 35 AND 44 THEN '35-44'
         WHEN Age BETWEEN 45 AND 54 THEN '45-54'
         ELSE '55+'
    END AS Age_Group,

    COUNT(*) AS Total_Employees,

    SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ELSE 0
END) AS Employees_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2)
    ) AS Attrition_Rate

From [dbo] . [WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY 
      CASE
           WHEN Age < 25 THEN 'Under 25'
           WHEN Age BETWEEN 25 AND 34 THEN '25-34'
           WHEN Age BETWEEN 35 AND 44 THEN '35-44'
           WHEN Age BETWEEN 45 AND 54 THEN '45-54'
           ELSE '55+'
      END
ORDER BY Attrition_Rate DESC;

-- Salary Wise Attrition
Select
     CASE
         WHEN MonthlyIncome < 3000 THEN 'Low Salary'
         WHEN MonthlyIncome BETWEEN 3000 AND 5000
THEN 'Medium Salary'
          WHEN MonthlyIncome BETWEEN 5001 AND 10000
THEN 'High Salary'
          ELSE 'Very High Salary'
      END AS Salary_Group,

      COUNT(*) AS Total_Employees,

          SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ELSE 0
END) AS Employees_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2)
    ) AS Attrition_Rate

From [dbo] . [WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY
     CASE
         WHEN MonthlyIncome < 3000 THEN 'Low Salary'
         WHEN MonthlyIncome BETWEEN 3000 AND 5000
THEN 'Medium Salary'
         WHEN MonthlyIncome BETWEEN 5001 AND 10000
THEN 'High Salary'
          ELSE 'Very High Salary'
      END
ORDER BY Attrition_Rate DESC;

-- Job Satisfaction
Select JobSatisfaction,
     
     COUNT(*) AS Total_Employees,

         SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ELSE 0
END) AS Employees_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2)
    ) AS Attrition_Rate

From [dbo] . [WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY JobSatisfaction
ORDER BY Attrition_Rate DESC;

-- Education Field Analysis
Select EducationField,
      COUNT(*) AS Total_Employee,

SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ElSE 0
END) AS Employee_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2))
       AS Attrition_Rate
From [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY EducationField
ORDER BY Attrition_Rate DESC;

-- Gender Analysis
Select Gender,
         COUNT(*) AS Total_Employee,

SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ElSE 0
END) AS Employee_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2))
       AS Attrition_Rate
From [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY Gender
ORDER BY Attrition_Rate DESC;

-- Marital Status Analysis
Select MaritalStatus,
          COUNT(*) AS Total_Employee,

SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ElSE 0
END) AS Employee_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2))
       AS Attrition_Rate
From [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY MaritalStatus
ORDER BY Attrition_Rate DESC;

-- Work-Life Balance Analysis
Select WorkLifeBalance,
          COUNT(*) AS Total_Employee,

SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ElSE 0
END) AS Employee_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2))
       AS Attrition_Rate
From [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY WorkLifeBalance
ORDER BY Attrition_Rate DESC;

-- Years at Company Analysis
Select YearsAtCompany,
          COUNT(*) AS Total_Employee,

SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ElSE 0
END) AS Employee_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2))
       AS Attrition_Rate
From [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY YearsAtCompany
ORDER BY YearsAtCompany;

--Distance From Home Analysis
Select DistanceFromHome,
          COUNT(*) AS Total_Employee,

SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ElSE 0
END) AS Employee_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2))
       AS Attrition_Rate
From [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY DistanceFromHome
ORDER BY Attrition_Rate DESC;

-- Environment Satisfaction Analysis
Select EnvironmentSatisfaction,
          COUNT(*) AS Total_Employee,

SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ElSE 0
END) AS Employee_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2))
       AS Attrition_Rate
From [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY EnvironmentSatisfaction
ORDER BY Attrition_Rate DESC;

-- Business Travel Analysis
Select BusinessTravel,
          COUNT(*) AS Total_Employee,

SUM(CASE WHEN Attrition = 'Yes'
      THEN 1 ElSE 0
END) AS Employee_Left,

CAST(SUM(CASE
          WHEN Attrition = 'Yes'
          THEN 1.0 ELSE 0
       END) * 100 / COUNT(*)
       AS decimal(10,2))
       AS Attrition_Rate
From [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]

GROUP BY BusinessTravel
ORDER BY Attrition_Rate DESC;
