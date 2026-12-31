Customer Churn Analysis

Project Overview

This project analyzes customer churn behavior to identify patterns associated with customer attrition and support data-driven retention decisions. The analysis combines Python-based EDA, SQL querying, and a Power BI dashboard for business reporting.

Business Problem

Customer churn directly impacts revenue and growth. This project answers:

- How many customers are churning?
- Which behaviors differ between churned and retained customers?
- How do complaints and service usage relate to churn?
- What actions can improve retention?

Dataset

- Records: 2,850 customers
- Key fields: Customer usage, SMS frequency, complaints, call failures, subscription length, age, customer value, churn status
- File: data/customer_churn.csv

Tools & Technologies

- Python (Pandas, NumPy, Matplotlib): Data cleaning and exploratory analysis
- SQL: Business questions and churn analysis queries
- Power BI: Interactive dashboard and KPI reporting
- Jupyter Notebook / Excel: Analysis workflow and data handling

Project Workflow

1. Data Cleaning: Checked missing values, duplicates, and data consistency.
2. EDA (Python): Compared churned vs. retained customer behavior and visualized trends.
3. SQL Analysis: Wrote queries to calculate churn metrics and segment patterns.
4. Dashboarding (Power BI): Built an interactive dashboard to track churn KPIs and segments.
5. Insights & Recommendations: Summarized findings into business actions.

Key Results

- Total Customers: 2,850
- Churned Customers: 446
- Retained Customers: 2,404
- Overall Churn Rate: 15.65%

Engagement Comparison (Retained vs. Churned)

Metric	Retained	Churned
Frequency of Use	77.87	30.70
Frequency of SMS	84.35	16.85
Customer Value	538.59	132.18

Additional Observations

- Customers with complaints showed a higher likelihood of churn.
- Age and subscription-length segments were analyzed to identify churn-risk groups.
- Call failures were reviewed as a potential service-quality indicator.

Dashboard Preview

Customer Churn Dashboard
Dashboard View 2
Dashboard View 3

If images do not render, see the screenshots in the repository or open powerbi/customer_churn_dashboard.pbix.

Business Recommendations

- Improve engagement: Target low-usage customers with personalized offers and loyalty programs.
- Strengthen complaint handling: Prioritize fast resolution and follow-up for customers who raise complaints.
- Proactive retention: Flag low-engagement/high-risk segments for retention campaigns.
- Monitor service quality: Track call failures and address recurring service issues.
- Increase customer value: Offer tailored plans based on usage patterns and tenure.

Repository Structure

Customer-Churn-Analysis/
├── data/                  # Dataset
├── notebooks/             # Python EDA notebook
├── sql/                   # SQL analysis queries
├── powerbi/               # Power BI dashboard (.pbix)
├── dashboard/             # Dashboard screenshots
└── README.md

How to Run

1. Clone the repository.
2. Open notebooks/customer_churn_analysis.ipynb in Jupyter Notebook.
3. Install required Python libraries (if needed): pandas, numpy, matplotlib.
4. Run the notebook cells to reproduce the analysis.
5. Open powerbi/customer_churn_dashboard.pbix in Power BI Desktop to explore the dashboard.

Conclusion

This project demonstrates an end-to-end data analytics workflow using Python, SQL, and Power BI to identify churn patterns and translate them into practical business recommendations.
