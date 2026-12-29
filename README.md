# Customer Churn Analysis

## Project Overview

Customer Churn Analysis is a data analytics project focused on understanding customer behaviour, identifying factors associated with customer churn, and generating actionable business insights to improve customer retention.

The project uses Python, SQL, and Power BI to explore customer data, analyse usage patterns, and present findings through an interactive dashboard.

## Business Problem

Customer churn is a major challenge for businesses because losing customers can negatively affect revenue and long-term growth.

The objective of this project is to understand:

- How many customers are leaving the service?
- What behavioural patterns are associated with customer churn?
- How do customer complaints and service usage relate to churn?
- What actions can businesses take to improve customer retention?

## Project Objectives

- Analyse customer churn patterns.
- Clean and prepare customer data.
- Identify important factors associated with churn.
- Perform exploratory data analysis.
- Write SQL queries to extract meaningful insights.
- Develop an interactive Power BI dashboard.
- Provide data-driven business recommendations.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and analysis |
| Pandas & NumPy | Data manipulation |
| Matplotlib | Data visualization |
| Jupyter Notebook | Exploratory data analysis |
| SQL | Data querying and analysis |
| Power BI | Interactive dashboard development |
| Excel | Data handling |

## Project Workflow

1. Data Collection – Worked with customer churn dataset.
2. Data Cleaning – Checked missing values, duplicates and data consistency.
3. Exploratory Data Analysis – Analysed customer behaviour and usage patterns using Python.
4. SQL Analysis – Used SQL queries to investigate customer churn and related factors.
5. Data Visualization – Created charts to understand customer trends.
6. Dashboard Development – Built an interactive Power BI dashboard.
7. Business Insights – Identified patterns and developed recommendations.

## Key Business Insights

### 1. Overall Customer Churn

- Total Customers: 2,850
- Churned Customers: 446
- Retained Customers: 2,404
- Overall Churn Rate: 15.65%

### 2. Customer Usage Analysis

Customers who churned demonstrated significantly lower average service usage compared with retained customers.

| Metric | Retained | Churned |
|---|---:|---:|
| Frequency of Use | 77.87 | 30.70 |
| Frequency of SMS | 84.35 | 16.85 |
| Customer Value | 538.59 | 132.18 |

### 3. Customer Complaints

The analysis indicated a strong association between customer complaints and churn.

Customers who experienced complaints showed a higher likelihood of leaving the service.

### 4. Customer Age

The age-based analysis identified a churn rate of 20.16% for customers aged 45.

### 5. Call Failures

Call failures were examined to understand whether service quality issues were associated with customer churn.

### 6. Subscription Length

Subscription duration was analysed to investigate differences in churn behaviour across customer tenure groups.

## Business Recommendations

Based on the observed patterns, the following actions could help improve customer retention:

1. Customer Engagement: Introduce loyalty programmes and personalized offers to encourage regular service usage.
2. Complaint Management: Improve complaint resolution and follow up with customers after resolving issues.
3. Customer Retention: Identify customers with low engagement and develop targeted retention campaigns.
4. Service Quality: Monitor call failures and improve network reliability.
5. Subscription Incentives: Introduce renewal benefits and long-term subscription offers.
6. Customer Value: Develop personalized packages to improve customer satisfaction and customer lifetime value.

## Power BI Dashboard

An interactive Power BI dashboard was developed to present key performance indicators and customer churn patterns.

**Dashboard Preview:**
<img width="1442" height="826" alt="Dashboard" src="https://github.com/user-attachments/assets/e888201c-6ce7-4eb0-8100-91c9751e3523" />
<img width="1458" height="827" alt="Photo2" src="https://github.com/user-attachments/assets/b8bf75bd-acb4-4da9-a66d-cd94dc0d4603" />
<img width="1447" height="827" alt="Photo1" src="https://github.com/user-attachments/assets/69b9feca-8386-4c48-a0af-f416fa959b69" />



## Project Files

- Python analysis notebook: `notebooks/customer_churn_analysis.ipynb`
- SQL queries: `sql/churn_analysis.sql`
- Power BI dashboard: `powerbi/customer_churn_dashboard.pbix`
- Dataset: `data/customer_churn.csv`

## Conclusion

This project demonstrates how Python, SQL, and Power BI can be used together to analyse customer churn and identify meaningful business patterns.

The analysis highlights the importance of customer engagement, service quality, and complaint management in understanding customer retention.

The findings can help businesses make informed decisions and develop strategies to reduce customer churn.

---

**Project Category:** Data Analytics

**Technologies:** Python | SQL | Power BI | Excel
