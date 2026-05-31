-- overall churn rate
SELECT Churn, COUNT(*) as total
FROM telco_churn
GROUP BY Churn;

-- churn by contract type
SELECT Contract, Churn, COUNT(*) as total
FROM telco_churn
GROUP BY Contract, Churn;

-- avg monthly charges (churnned vs stayed)
SELECT Churn, ROUND(AVG(MonthlyCharges), 2) as avg_monthly_charges
FROM telco_churn
GROUP BY Churn;

-- churn by tenure group
SELECT 
  CASE 
    WHEN tenure < 12 THEN '0-1 year'
    WHEN tenure < 24 THEN '1-2 years'
    WHEN tenure < 48 THEN '2-4 years'
    ELSE '4+ years'
  END as tenure_group,
  Churn,
  COUNT(*) as total
FROM telco_churn
GROUP BY tenure_group, Churn
ORDER BY tenure_group;

-- churn by internet device type
SELECT InternetService, Churn, COUNT(*) as total
FROM telco_churn
GROUP BY InternetService, Churn
ORDER BY InternetService;

-- high value customers at risk
SELECT Contract, PaymentMethod,
       ROUND(AVG(MonthlyCharges), 2) as avg_charges,
       COUNT(*) as churned_count
FROM telco_churn
WHERE Churn = 'Yes'
GROUP BY Contract, PaymentMethod
ORDER BY avg_charges DESC;

-- snr citizens churn rate
SELECT SeniorCitizen, Churn, COUNT(*) as total
FROM telco_churn
GROUP BY SeniorCitizen, Churn;