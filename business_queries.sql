/*
=============================================================================
 Project: Customer Shopping Behavior Analysis
 File: business_queries.sql
 Description: SQL queries to answer real-world business questions.
 Database: PostgreSQL (pgAdmin)
=============================================================================
*/

-- ==========================================
-- Q1. Which division generates the highest total revenue from purchases?
-- ==========================================
SELECT division, SUM(purchase_amount) AS total_revenue
FROM customer_behavior
GROUP BY division
ORDER BY total_revenue DESC;

-- ==========================================
-- Q2. What is the average purchase amount for male versus female customers?
-- ==========================================
SELECT gender, ROUND(AVG(purchase_amount)::numeric, 2) AS avg_purchase_amount
FROM customer_behavior
GROUP BY gender;

-- ==========================================
-- Q3. Which payment method is used most frequently by customers?
-- ==========================================
SELECT payment_method, COUNT(*) AS usage_count
FROM customer_behavior
GROUP BY payment_method
ORDER BY usage_count DESC;

-- ==========================================
-- Q4. How does the average purchase amount differ between subscribed and non-subscribed customers?
-- ==========================================
SELECT subscription_status, ROUND(AVG(purchase_amount)::numeric, 2) AS avg_purchase_amount
FROM customer_behavior
GROUP BY subscription_status;

-- ==========================================
-- Q5. Which season generates the highest total sales and order volume?
-- ==========================================
SELECT season, SUM(purchase_amount) AS total_sales, COUNT(*) AS total_orders
FROM customer_behavior
GROUP BY season
ORDER BY total_sales DESC;

-- ==========================================
-- Q6. Do customers who receive a discount spend more on average than those who do not?
-- ==========================================
SELECT discount_applied, ROUND(AVG(purchase_amount)::numeric, 2) AS avg_purchase_amount
FROM customer_behavior
GROUP BY discount_applied;

-- ==========================================
-- Q7. Which age group has the highest average purchase amount?
-- ==========================================
SELECT 
    CASE 
        WHEN age < 25 THEN 'Under 25'
        WHEN age BETWEEN 25 AND 34 THEN '25-34'
        WHEN age BETWEEN 35 AND 44 THEN '35-44'
        WHEN age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END AS age_group,
    ROUND(AVG(purchase_amount)::numeric, 2) AS avg_purchase_amount
FROM customer_behavior
GROUP BY 1
ORDER BY avg_purchase_amount DESC;

-- ==========================================
-- Q8. Which shipping type has the highest average customer review rating?
-- ==========================================
SELECT shipping_type, ROUND(AVG(review_rating)::numeric, 2) AS avg_review_rating
FROM customer_behavior
WHERE review_rating IS NOT NULL
GROUP BY shipping_type
ORDER BY avg_review_rating DESC;

-- ==========================================
-- Q9. What are the top 5 most purchased items by order count and total revenue?
-- ==========================================
SELECT item_purchased, COUNT(*) AS order_count, SUM(purchase_amount) AS total_revenue
FROM customer_behavior
GROUP BY item_purchased
ORDER BY order_count DESC, total_revenue DESC
LIMIT 5;

-- ==========================================
-- Q10. How does the average purchase amount differ across customer loyalty groups based on previous purchases?
-- ==========================================
SELECT 
    CASE 
        WHEN previous_purchases >= 30 THEN '30+ purchases (Loyal)'
        WHEN previous_purchases BETWEEN 15 AND 29 THEN '15-29 purchases (Regular)'
        ELSE 'Below 15 purchases (New/Occasional)'
    END AS loyalty_group,
    ROUND(AVG(purchase_amount)::numeric, 2) AS avg_purchase_amount
FROM customer_behavior
GROUP BY 1
ORDER BY avg_purchase_amount DESC;