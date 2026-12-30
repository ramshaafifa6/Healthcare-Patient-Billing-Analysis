-- Healthcare Patient & Billing Analysis (MySQL)
-- Author: Ramsha Afifa

SELECT 
    department,
    COUNT(*) AS total_visits,
    ROUND(SUM(total_bill_inr), 2) AS total_billing_inr,
    ROUND(AVG(length_of_stay_days), 2) AS avg_los_days,
    ROUND(SUM(CASE WHEN readmitted_30d = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS readmission_rate_pct
FROM healthcare_visits
GROUP BY department
ORDER BY total_billing_inr DESC;
