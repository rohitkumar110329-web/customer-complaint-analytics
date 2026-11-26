# Customer Complaint & Experience Analytics

## Project Overview
An end-to-end data analytics project examining customer complaints across financial products and institutions. The workflow covers data cleaning in Excel, relational querying in MySQL, interactive dashboarding in Power BI, and executive reporting.

## Tools & Technologies
- **Excel:** Data cleaning, standardization, and formatting (`cleaned_complaints.xlsx`)
- **MySQL:** Relational storage (`complaints_db.cleaned_complaints`) and exploratory SQL analysis (`complaint_analysis.sql`)
- **Power BI Desktop:** DAX KPI modeling and interactive reporting (`customer_experience_report.pbix`)

## Repository Structure
- `cleaned_complaints.xlsx` — Cleaned dataset (`Cleaned_Data` sheet)
- `complaint_analysis.sql` — 8 SQL queries covering trends, product breakdown, issue frequency, and SLA metrics
- `customer_experience_report.pbix` — Interactive Power BI dashboard
- `dashboard_screenshot.png` — Visual snapshot of the Power BI report
- `customer_complaint_analysis.pdf` — Executive summary, key findings, and recommendations
- `AI_USAGE.md` — Documentation of AI assistance during development

## Dashboard Highlights
- **KPIs:** Total Complaints (~5K), Open Complaints (311), Closed Complaints (~5K), Timely Response Rate (90.10%), Average Response Time (8.76 days)
- **Visuals:** Monthly Complaint Trend (Line Chart), Complaints by Financial Product (Bar Chart), Top Issue Categories (Bar Chart), Timely Response Rate by Company (Column Chart)
- **Interactive Slicers:** Date Received, Company Name, Financial Product
-