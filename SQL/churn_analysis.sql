
SELECT *
FROM churn_data
LIMIT 10;
DESCRIBE churn_data;
SELECT
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate_percentage
FROM churn_data;
SELECT
    churn,
    COUNT(*) AS total_customers
FROM churn_data
GROUP BY churn;
SELECT
    age,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate
FROM churn_data
GROUP BY age
ORDER BY churn_rate DESC;
SELECT
    complains,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate
FROM churn_data
GROUP BY complains;

SELECT
    tariff_plan,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate
FROM churn_data
GROUP BY tariff_plan
ORDER BY churn_rate DESC;

SELECT
    status,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate
FROM churn_data
GROUP BY status
ORDER BY churn_rate DESC;

SELECT
    churn,
    ROUND(AVG(seconds_of_use), 2) AS avg_seconds_of_use,
    ROUND(AVG(frequency_of_use), 2) AS avg_frequency_of_use,
    ROUND(AVG(frequency_of_sms), 2) AS avg_frequency_of_sms
FROM churn_data
GROUP BY churn;

SELECT
    churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(customer_value), 2) AS avg_customer_value
FROM churn_data
GROUP BY churn;

SELECT
    complains,
    status,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate
FROM churn_data
GROUP BY complains, status
ORDER BY churn_rate DESC;

SELECT
    age,
    tariff_plan,
    customer_value,
    churn
FROM churn_data
ORDER BY customer_value DESC
LIMIT 10;

SELECT
    tariff_plan,
    churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(customer_value), 2) AS avg_customer_value
FROM churn_data
GROUP BY tariff_plan, churn
ORDER BY tariff_plan, churn;

SELECT
    subscription_length,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate
FROM churn_data
GROUP BY subscription_length
ORDER BY subscription_length;

SELECT
    CASE
        WHEN subscription_length BETWEEN 3 AND 12 THEN '3-12'
        WHEN subscription_length BETWEEN 13 AND 24 THEN '13-24'
        WHEN subscription_length BETWEEN 25 AND 36 THEN '25-36'
        ELSE '37-47'
    END AS subscription_range,

    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate

FROM churn_data
GROUP BY subscription_range
ORDER BY MIN(subscription_length);

SELECT
    charge_amount,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate
FROM churn_data
GROUP BY charge_amount
ORDER BY charge_amount;

SELECT
    call_failure,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate
FROM churn_data
GROUP BY call_failure
ORDER BY call_failure;

SELECT
    CASE
        WHEN call_failure BETWEEN 0 AND 5 THEN '0-5'
        WHEN call_failure BETWEEN 6 AND 10 THEN '6-10'
        WHEN call_failure BETWEEN 11 AND 15 THEN '11-15'
        WHEN call_failure BETWEEN 16 AND 20 THEN '16-20'
        WHEN call_failure BETWEEN 21 AND 25 THEN '21-25'
        ELSE '26-36'
    END AS call_failure_range,

    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate

FROM churn_data
GROUP BY call_failure_range
ORDER BY MIN(call_failure);

SELECT
    SUM(call_failure IS NULL) AS missing_call_failure,
    SUM(complains IS NULL) AS missing_complains,
    SUM(subscription_length IS NULL) AS missing_subscription_length,
    SUM(charge_amount IS NULL) AS missing_charge_amount,
    SUM(seconds_of_use IS NULL) AS missing_seconds_of_use,
    SUM(frequency_of_use IS NULL) AS missing_frequency_of_use,
    SUM(frequency_of_sms IS NULL) AS missing_frequency_of_sms,
    SUM(distinct_called_numbers IS NULL) AS missing_distinct_called_numbers,
    SUM(age_group IS NULL) AS missing_age_group,
    SUM(tariff_plan IS NULL) AS missing_tariff_plan,
    SUM(status IS NULL) AS missing_status,
    SUM(age IS NULL) AS missing_age,
    SUM(customer_value IS NULL) AS missing_customer_value,
    SUM(churn IS NULL) AS missing_churn
FROM churn_data;

SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(call_failure) AS missing_call_failure,
    COUNT(*) - COUNT(complains) AS missing_complains,
    COUNT(*) - COUNT(subscription_length) AS missing_subscription_length,
    COUNT(*) - COUNT(charge_amount) AS missing_charge_amount,
    COUNT(*) - COUNT(seconds_of_use) AS missing_seconds_of_use,
    COUNT(*) - COUNT(frequency_of_use) AS missing_frequency_of_use,
    COUNT(*) - COUNT(frequency_of_sms) AS missing_frequency_of_sms,
    COUNT(*) - COUNT(distinct_called_numbers) AS missing_distinct_called_numbers,
    COUNT(*) - COUNT(age_group) AS missing_age_group,
    COUNT(*) - COUNT(tariff_plan) AS missing_tariff_plan,
    COUNT(*) - COUNT(status) AS missing_status,
    COUNT(*) - COUNT(age) AS missing_age,
    COUNT(*) - COUNT(customer_value) AS missing_customer_value,
    COUNT(*) - COUNT(churn) AS missing_churn
FROM churn_data;

SELECT
    'call_failure' AS column_name,
    COUNT(*) - COUNT(call_failure) AS missing_values
FROM churn_data

UNION ALL

SELECT 'complains', COUNT(*) - COUNT(complains) FROM churn_data
UNION ALL
SELECT 'subscription_length', COUNT(*) - COUNT(subscription_length) FROM churn_data
UNION ALL
SELECT 'charge_amount', COUNT(*) - COUNT(charge_amount) FROM churn_data
UNION ALL
SELECT 'seconds_of_use', COUNT(*) - COUNT(seconds_of_use) FROM churn_data
UNION ALL
SELECT 'frequency_of_use', COUNT(*) - COUNT(frequency_of_use) FROM churn_data
UNION ALL
SELECT 'frequency_of_sms', COUNT(*) - COUNT(frequency_of_sms) FROM churn_data
UNION ALL
SELECT 'distinct_called_numbers', COUNT(*) - COUNT(distinct_called_numbers) FROM churn_data
UNION ALL
SELECT 'age_group', COUNT(*) - COUNT(age_group) FROM churn_data
UNION ALL
SELECT 'tariff_plan', COUNT(*) - COUNT(tariff_plan) FROM churn_data
UNION ALL
SELECT 'status', COUNT(*) - COUNT(status) FROM churn_data
UNION ALL
SELECT 'age', COUNT(*) - COUNT(age) FROM churn_data
UNION ALL
SELECT 'customer_value', COUNT(*) - COUNT(customer_value) FROM churn_data
UNION ALL
SELECT 'churn', COUNT(*) - COUNT(churn) FROM churn_data;

SELECT
    COUNT(*) AS total_records,
    SUM(churn) AS churned_records,
    COUNT(*) - SUM(churn) AS retained_records,
    ROUND(AVG(churn) * 100, 2) AS churn_rate,
    ROUND(AVG(customer_value), 2) AS avg_customer_value
FROM churn_data;