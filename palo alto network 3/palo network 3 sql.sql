----CREATE TABLE palo_alto_engagement (
 --- -  "Age" INT,
 ----   "Attrition" INT,
 -----   "BusinessTravel" VARCHAR(50),
 ------   "DailyRate" INT,
  ----  "Department" VARCHAR(50),
  -----  "DistanceFromHome" INT,
   ---- "Education" INT,
  ----  "EducationField" VARCHAR(50),
    "EnvironmentSatisfaction" INT,
    "Gender" VARCHAR(10),
    "HourlyRate" INT,
    "JobInvolvement" INT,
    "JobLevel" INT,
    "JobRole" VARCHAR(50),
    "JobSatisfaction" INT,
    "MaritalStatus" VARCHAR(20),
    "MonthlyIncome" INT,
    "MonthlyRate" INT,
    "NumCompaniesWorked" INT,
    "OverTime" VARCHAR(5),
    "PercentSalaryHike" INT,
    "PerformanceRating" INT,
    "RelationshipSatisfaction" INT,
    "StockOptionLevel" INT,
    "TotalWorkingYears" INT,
    "TrainingTimesLastYear" INT,
    "WorkLifeBalance" INT,
    "YearsAtCompany" INT,
    "YearsInCurrentRole" INT,
    "YearsSinceLastPromotion" INT,
    "YearsWithCurrManager" INT,
    "OverTime_Encoded" INT,
    "BusinessTravel_Encoded" INT,
    "Gender_Encoded" INT,
    "MaritalStatus_Encoded" INT,
    "EngagementIndex" NUMERIC(5,2),
    "BurnoutRisk" VARCHAR(10),
    "BurnoutRisk_Encoded" INT,
    "WorkloadStressIndicator" INT,
    "SatisfactionStd" NUMERIC(5,3),
    "SatisfactionStabilityScore" NUMERIC(5,3),
    "WorkLifeBalanceIndex" NUMERIC(5,3),
    "TenureBand" VARCHAR(20)
);


select* from palo_alto_engagement;

select count(*) from palo_alto_engagement;

SELECT 
    COUNT(*) AS total_employees,
    SUM("Attrition") AS total_attrition,
    ROUND(AVG("Attrition"::numeric) * 100, 2) AS attrition_rate_pct
FROM palo_alto_engagement;

SELECT 
    "Department",
    ROUND(AVG("EngagementIndex")::numeric, 2) AS avg_engagement,
    COUNT(*) AS total_employees
FROM palo_alto_engagement
GROUP BY "Department"
ORDER BY avg_engagement DESC;


SELECT 
    "BurnoutRisk",
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM palo_alto_engagement
GROUP BY "BurnoutRisk"
ORDER BY employee_count DESC;


SELECT 
    "OverTime",
    ROUND(AVG("EngagementIndex")::numeric, 2) AS avg_engagement,
    ROUND(AVG("WorkLifeBalanceIndex")::numeric, 2) AS avg_wlb,
    COUNT(*) AS total
FROM palo_alto_engagement
GROUP BY "OverTime";


SELECT 
    "Department", "JobRole", "OverTime",
    "WorkLifeBalance", "EngagementIndex", "BurnoutRisk"
FROM palo_alto_engagement
WHERE "BurnoutRisk" = 'High'
ORDER BY "EngagementIndex" ASC;

SELECT 
    "JobLevel",
    ROUND(AVG("EngagementIndex")::numeric, 2) AS avg_engagement,
    ROUND(AVG("MonthlyIncome")::numeric, 2) AS avg_salary,
    COUNT(*) AS total
FROM palo_alto_engagement
GROUP BY "JobLevel"
ORDER BY "JobLevel";


SELECT 
    "TenureBand",
    ROUND(AVG("EngagementIndex")::numeric, 2) AS avg_engagement,
    ROUND(AVG("BurnoutRisk_Encoded")::numeric, 2) AS avg_burnout,
    COUNT(*) AS total
FROM palo_alto_engagement
GROUP BY "TenureBand"
ORDER BY "TenureBand";


SELECT 
    CASE WHEN "Attrition" = 1 THEN 'Left' ELSE 'Stayed' END AS status,
    ROUND(AVG("EngagementIndex")::numeric, 2) AS avg_engagement,
    ROUND(AVG("WorkLifeBalanceIndex")::numeric, 2) AS avg_wlb,
    ROUND(AVG("WorkloadStressIndicator")::numeric, 2) AS avg_stress,
    COUNT(*) AS total
FROM palo_alto_engagement
GROUP BY "Attrition";

SELECT 
    "BusinessTravel",
    ROUND(AVG("EngagementIndex")::numeric, 2) AS avg_engagement,
    SUM(CASE WHEN "BurnoutRisk" = 'High' THEN 1 ELSE 0 END) AS high_burnout_count,
    COUNT(*) AS total
FROM palo_alto_engagement
GROUP BY "BusinessTravel"
ORDER BY high_burnout_count DESC;


SELECT 
    "Department", "JobRole", "OverTime",
    "EngagementIndex", "BurnoutRisk",
    "WorkloadStressIndicator", "SatisfactionStabilityScore"
FROM palo_alto_engagement
WHERE "BurnoutRisk" = 'High' 
AND "EngagementIndex" < 2.5
ORDER BY "WorkloadStressIndicator" DESC
LIMIT 10;


SELECT 
    "Department", "JobRole", "EngagementIndex",
    RANK() OVER(PARTITION BY "Department" ORDER BY "EngagementIndex" DESC) AS dept_rank
FROM palo_alto_engagement;

SELECT 
    "Department", "BurnoutRisk",
    COUNT(*) OVER(PARTITION BY "Department") AS dept_total,
    COUNT(*) OVER(PARTITION BY "Department", "BurnoutRisk") AS burnout_count
FROM palo_alto_engagement;

