# Power BI DAX Measures — Healthcare Analytics
```dax
Total Visits = COUNTROWS(healthcare_visits_cleaned)
Total Billing = SUM(healthcare_visits_cleaned[total_bill_inr])
Insurance Coverage % = DIVIDE(SUM(healthcare_visits_cleaned[insurance_covered_inr]), [Total Billing], 0)
Readmission Rate % = DIVIDE(CALCULATE([Total Visits], healthcare_visits_cleaned[readmitted_30d]="Yes"), [Total Visits], 0)
```
