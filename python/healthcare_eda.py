import pandas as pd

df = pd.read_csv("../data/healthcare_visits_cleaned.csv")
print(f"Total Visits: {len(df)}")
print(f"Total Billing: INR {df['total_bill_inr'].sum():,.2f}")
print(f"30-Day Readmission Rate: {(df['readmitted_30d'] == 'Yes').mean() * 100:.2f}%")
