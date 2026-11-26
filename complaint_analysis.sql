USE complaints_db;

-- 1. Total Complaints
SELECT COUNT(*) AS total_complaints
FROM cleaned_complaints;

-- 2. Monthly Complaint Trends
SELECT DATE_FORMAT(STR_TO_DATE(date_received, '%d-%m-%Y'), '%Y-%m') AS complaint_month,
       COUNT(*) AS total_complaints
FROM cleaned_complaints
GROUP BY complaint_month
ORDER BY complaint_month;

-- 3. Complaints by Financial Product
SELECT financial_product,
       COUNT(*) AS total_complaints
FROM cleaned_complaints
GROUP BY financial_product
ORDER BY total_complaints DESC;

-- 4. Most Frequently Reported Issues
SELECT issue_category,
       COUNT(*) AS total_complaints
FROM cleaned_complaints
GROUP BY issue_category
ORDER BY total_complaints DESC;

-- 5. Complaints by Company
SELECT company_name,
       COUNT(*) AS total_complaints
FROM cleaned_complaints
GROUP BY company_name
ORDER BY total_complaints DESC;

-- 6. Complaints by Customer State
SELECT state,
       COUNT(*) AS total_complaints
FROM cleaned_complaints
GROUP BY state
ORDER BY total_complaints DESC;

-- 7. Timely-Response Percentage by Company (Excluding Open Complaints)
SELECT company_name,
       COUNT(*) AS closed_complaints,
       ROUND(
           100.0 * SUM(CASE WHEN timely_response = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
           2
       ) AS timely_response_pct
FROM cleaned_complaints
WHERE response_status = 'Closed'
GROUP BY company_name
ORDER BY timely_response_pct DESC;

-- 8. Average Response Time in Days by Company (Excluding Open Complaints)
SELECT company_name,
       ROUND(
           AVG(DATEDIFF(
               STR_TO_DATE(date_company_responded, '%d-%m-%Y'),
               STR_TO_DATE(date_received, '%d-%m-%Y')
           )),
           2
       ) AS avg_response_days
FROM cleaned_complaints
WHERE response_status = 'Closed'
GROUP BY company_name
ORDER BY avg_response_days ASC;