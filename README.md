# HR Analytics: Employee Attrition (SQL + Power BI)

## Project Overview
An end-to-end HR analytics project that analyses employee attrition. SQL Server was used for data quality checks and analysis, and Power BI for an interactive dashboard.

## Objective
- Understand which employees leave the company
- Identify key factors behind attrition (overtime, age, salary, department, etc.)
- Support HR teams with data-driven retention decisions

## Dataset
IBM HR Employee Attrition dataset (1,470 employee records)

## Tools Used
- **SQL Server (SSMS):** data quality checks and analysis
- **Power BI:** interactive dashboard and visualisation

## Dashboard
![HR Analytics Dashboard](dashboard.png)

**KPIs:** Total Employees (1,470), Attrition Count (237), Attrition Rate (16.12%), Active Employees (1,233)

**Visuals:** Attrition by Department, Gender, Overtime, Age Group and Salary Band, with slicers for Department, Gender and Job Role.

## SQL Analysis
- Data quality checks: row and column count, duplicates, missing values
- Overall attrition rate
- Attrition by department, job role, age group, salary group, gender and marital status
- Impact of overtime, job satisfaction, work-life balance and environment satisfaction
- Attrition by years at company, distance from home, business travel and education field

## Key Insights
- Overall attrition rate is **16.12%** (237 of 1,470 employees left)
- **Overtime is a major driver:** employees working overtime have a **30.53%** attrition rate vs **10.44%** for those who don't (about 3x higher)
- **Sales** has the highest department attrition rate (20.63%), followed by Human Resources (19.05%) and Research & Development (13.84%)
- Employees aged **26-35** account for the most attrition (116 of 237)
- About **69%** of leavers (163) were in the lowest salary band (up to 5K)

## Recommendations
- Review overtime policies and workload, especially for high-risk groups
- Focus retention efforts on younger employees (26-35)
- Review compensation for the lowest salary band
- Look into why attrition is highest in Sales and address it with targeted retention steps

## Files in this Repository
| File | Description |
|------|-------------|
| `HR_Analytics_SQL Project.sql` | SQL queries for data checks and analysis |
| `HR Analytics Dashboard.pbix` | Power BI dashboard |
| `WA_Fn-UseC_-HR-Employee-Attrition.csv` | Dataset |
| `dashboard.png` | Dashboard screenshot |

## Author
**Omkar Jadhav**
Aspiring Data Analyst | Excel, SQL, Python, Power BI
Mumbai, India
GitHub: [OmkarJadhav11005](https://github.com/OmkarJadhav11005)
