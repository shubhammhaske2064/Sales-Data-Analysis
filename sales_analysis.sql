CREATE DATABASE sales_project;
USE sales_project;

CREATE TABLE sales_data (
    Order_ID VARCHAR(20),
    Customer_ID VARCHAR(20),
    Customer_Name VARCHAR(100),
    Gender VARCHAR(20),
    Age INT,
    Region VARCHAR(20),
    Product_ID VARCHAR(20),
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Quantity INT,
    Unit_Price VARCHAR(20),
    Discount_Pct DECIMAL(5,2),
    Sales_Amount VARCHAR(20),
    Cost_Price VARCHAR(20),
    Profit VARCHAR(20),
    Profit_Status VARCHAR(20),
    Payment_Mode VARCHAR(20),
    Sales_Channel VARCHAR(20),
    Delivery_Status VARCHAR(20),
    Rating INT,
    Order_Date VARCHAR(20),
    City VARCHAR(50),
    Final_State VARCHAR(50)
);

-- Total sales
select round(sum(sales_amount),2) as total_sales
from sales_data;

-- Total Profit
select round(sum(profit),2) as total_profit 
from sales_data;

-- Total Orders
select count(distinct(order_id)) as total_orders 
from sales_data;

-- Top 10 products
select product_name, round(sum(sales_amount),2) as total_sales
from sales_data 
group by product_name
order by sum(sales_amount) desc
limit 10;
 
-- Sales by Category
select category, round(sum(sales_amount),2) as total_sales
from sales_data 
group by category
order by total_sales desc;

-- Top Cities by Revenue
select city, round(sum(sales_amount),2) as total_sales
from sales_data 
group by city
order by total_sales desc
limit 3;

-- Most Profitable Categories
select category, round(sum(profit),2) as total_profit
from sales_data
group by category 
order by total_profit desc
limit 1;

-- Payment Mode Analysis
select sales_channel, 
count(*) as orders,
round(sum(sales_amount),2) as total_sales
from sales_data
group by sales_channel;

-- Return Rate
select 
round(sum(case 
				when delivery_status = "Returned" then 1 
                else 0
                end)*100/count(*),2) as return_rate
from sales_data;

-- Monthly Sales Trend

select
monthname(str_to_date(order_date,'%d-%m-%Y')) as month,
round(sum(sales_amount),2) as total_sales
from sales_data
group by
month(str_to_date(order_date,'%d-%m-%Y')),
monthname(str_to_date(order_date,'%d-%m-%Y'))
order by month(str_to_date(order_date,'%d-%m-%Y'));

-- Customer Lifetime Value
select customer_id, round(sum(sales_amount),2) as lifetime_value
from sales_data 
group by customer_id
order by lifetime_value desc 
limit 10;

-- Sales Channel Performance
select sales_channel,
round(sum(sales_amount),2) as sales, 
round(sum(profit),2) as profit
from sales_data 
group by sales_channel;

-- Avg order value(AOV)
select round(sum(sales_amount)/count(distinct order_id),2) as AOV
from sales_data;

-- Profit Margin by Category
select category,
round(sum(profit)*100/ sum(sales_amount),2) as profit_margin
from sales_data
group by category;

-- Top Customers
select customer_name, round(sum(sales_amount),2) as total_sales
from sales_data 
group by customer_name
order by total_sales desc
limit 10;

select * from sales_data
limit 5;















