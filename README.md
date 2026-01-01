Credit Risk Analysis & Scoring Project
1. Project Overview

This project analyzes credit risk using the German Credit dataset with the goal of understanding default behavior, identifying high-risk customers, and evaluating the business impact of a rule-based credit risk model.

The project is designed from a banking business perspective, simulating how financial institutions assess loan applicants and manage default risk.

2. Business Objectives

Analyze overall portfolio default rate

Identify key risk drivers of default

Segment customers by risk level

Build a rule-based credit risk scoring model

Evaluate loss reduction when rejecting high-risk customers

3. Dataset

Source: German Credit Dataset

Records: 1,000 customers

Target variable:

is_default = 1 → customer defaulted

is_default = 0 → customer did not default

Key features include:

Credit amount

Loan duration

Checking & savings account status

Credit history

Employment & job quality

Age

Loan purpose

4. Tools & Technologies

SQL Server

Data cleaning & transformation

Exploratory Data Analysis (EDA)

Risk segmentation

Risk scoring logic

Power BI

Portfolio KPIs

Risk segmentation dashboard

Business impact visualization

5. Project Structure
credit-risk-analysis/
│
├── 01_data_cleaning.sql          -- Create clean analytical view
├── 02_baseline_analysis.sql      -- Portfolio baseline & default rate
├── 03_feature_risk_analysis.sql  -- Risk analysis by features
├── 04_risk_scoring_model.sql     -- Rule-based risk score
├── 05_model_evaluation.sql       -- Confusion matrix & ROI analysis
├── 06_business_summary.sql       -- Executive summary for business
│
├── power_bi_dashboard.pbix
└── README.md

6. Data Preparation

Created vw_german_credit_clean

Converted target variable from class to is_default

Checked missing values on critical features

Ensured consistent categorical values

7. Exploratory Data Analysis (EDA)

Default rate analysis was performed across:

Credit amount (binning)

Loan duration

Credit history

Checking & savings status

Employment & job quality

Age

Loan purpose

For each segment:

Customer count

Default count

Default rate
(Segments with small sample size were excluded)

Key insight:
Customers with poor checking status, critical credit history, long loan duration, low savings, and young age show significantly higher default risk.

8. Risk Scoring Model

A rule-based scoring model was built based on business insights.

Risk score components include:

Checking account status

Credit history

Loan duration

Credit amount

Savings level

Age

Loan purpose

Customers are classified into:

LOW RISK

LOW–MEDIUM RISK

MEDIUM RISK

HIGH RISK

9. Model Evaluation

Confusion matrix

Accuracy, recall, precision

Business simulation:

Reject HIGH RISK customers only

Result:
Rejecting high-risk customers significantly reduces potential loss while keeping most loan volume.

10. Business Impact

Default rate: ~30%

High-risk customers represent a small portion of customers but a large share of potential loss

The model improves portfolio quality with a simple, interpretable approach

11. Power BI Dashboard

Dashboard includes:

Portfolio overview KPIs

Default rate by risk tier

Credit exposure & potential loss

Risk segmentation analysis

12. Conclusion

This project demonstrates how SQL-based analysis and business logic can deliver actionable insights in credit risk management without complex machine learning models.

13. Author

Đoàn Hải Xuyên
Aspiring Data Analyst
Skills: SQL | Power BI | Data Analysis | Business Thinking