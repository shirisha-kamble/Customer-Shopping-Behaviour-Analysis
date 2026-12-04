create database customer_shopping_analysis ;
show databases;
use customer_shopping_analysis;
select * from customer_shopping limit 10;

-- Total number of customer records 
-- How many records are present in customer shopping dataset ? 
SELECT COUNT(*) AS total_records 
FROM customer_shopping;


-- What is the total sales amount for each product category ?
-- Sales by product category
SELECT category,
SUM(quantity * price) AS total_sales
FROM customer_shopping
GROUP BY category
ORDER BY total_sales DESC; 



-- which payment method is used most frequently by customers ?
-- Most popular payment methods
SELECT payment_method,
COUNT(*) AS transactions
FROM customer_shopping
GROUP BY payment_method
ORDER BY transactions DESC;  



-- What is the average product price for each category ?
-- Category - wise average price
select category,
round(avg(price),2) as avg_price
from customer_shopping
group by category
order by avg_price DESC;   



-- Which age group generates the highest total sales? What are the total transactions and average sales for each age group?
-- Age group-wise shopping analysis
select age_group,
count(*) as total_transactions,
round(avg(sales_),2) as total_sales,
round(avg(sales_),2) as avg_sales
from customer_shopping
group by age_group
order by total_sales DESC;  


-- How many transactions and how much total sales are associated with each payment method ? 
-- Payment method analysis
select payment_method,
count(*) as total_transactions,
round(sum(sales_),2) as total_sales
from customer_shopping
group by payment_method
order by total_sales DESC;  


-- Which shopping mall has the highest total sales? Find the total transactions and sales for each mall.
-- Shopping mall analysis
select shopping_mall,
count(*) as total_transactions,
round(sum(sales_),2) as total_sales
from customer_shopping
group by shopping_mall
order by total_sales DESC;
 
 
 
 -- Which product category has the highest total quantity sold ?
 -- Product category anlysis
 select category,
 count(*) as total_transactions,
 sum(quantity) as units_sold,
 round(sum(sales_),2) as total_sales
 from customer_shopping
 group by category
 order by total_sales DESC; 
 
 
 -- Which gender has the highest total sales? Compare the total transactions and sales for male and female customers.
 -- Gender-wise shopping analysis
 select gender,
 count(*) as total_transactions,
 round(sum(sales_),2) as total_sales
 from customer_shopping
 group by gender
 order by total_sales DESC;  
 
 
 -- Which month has the highest total sales? Calculate the total sales for each month.
 -- Monthly sales analysis
 select month(invoice_date) as month_number,
 monthname(invoice_date)as month_name,
 round(sum(sales_),2) as total_sales
 from customer_shopping
 group by month(invoice_date),
 monthname(invoice_date)
 order by total_sales DESC; 
 
 
 -- What are the total revenue, total number of records, and average sales per record?
 -- Total revenue
 select round(sum(sales_),2) as total_revenue,
 count(*) as total_transactions,
 round(avg(sales_),2) as average_transaction_value
 from customer_shopping;
