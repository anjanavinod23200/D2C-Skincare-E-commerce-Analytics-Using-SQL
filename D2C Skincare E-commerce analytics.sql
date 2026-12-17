#D2C SKINCARE E-COMMERCE ANALYTICS DATASET

#SQL - DATABASE CREATION AND SELECTION
# Creating a Database 
Create Database D2C_Skincare_Analytics;

# Using a Database 
use D2C_Skincare_Analytics;

#IMPORTING SIX TABLES INTO THE DATABASE 
#Viewing all tables in the Database 
show tables;

#Modifying Data Types of Table Column
#Customers
alter table customers modify column signup_date DATE, modify column customer_id varchar (50), modify column customer_name varchar(50), modify column city varchar (50), modify column state varchar(50), modify column gender varchar (10), modify column age_group varchar (10), modify column acquisition_channel varchar (50);
desc customers;
#Order Items
alter table order_items modify column order_item_id varchar (50), modify column order_id varchar(50), modify column product_id varchar(50), modify column item_total decimal(10,2);
desc order_items;
#Orders
alter table orders modify column order_date DATE,  modify column delivered_date DATE , modify column order_id varchar(50), modify column customer_id varchar(50), modify order_status varchar (50), modify column payment_method varchar (50), modify column sales_channel varchar (50), modify column gross_amount decimal (10,2), modify column discount_amount decimal (10,2), modify column final_amount decimal (10,2);
desc orders;
#Products
alter table products modify column launch_date DATE, modify column product_id varchar(50), modify column category varchar (50), modify column concern varchar (50), modify column skin_type varchar (50), modify column key_ingredient varchar (50), modify column size varchar (15);
desc products;
#Returns
alter table returns modify column return_date DATE,  modify column return_id varchar(50), modify column order_id varchar(50), modify column product_id varchar(50), modify column return_reason varchar (50), modify column refund_status varchar (50);
desc returns;
#Reviews
alter table reviews modify column review_date DATE, modify column review_id varchar(50), modify column customer_id varchar(50), modify column product_id varchar(50), modify column order_id varchar (50);
desc reviews;

#Viewing all Recorrds from the Tables 
select * from customers;
select * from order_items;
select * from orders;
select * from products;
select * from returns;
select * from reviews;

#Setting Primary Keys :
alter table customers add primary key (customer_id);
alter table order_items add primary key (order_item_id);
alter table orders add primary key (order_id);
alter table products add primary key (product_id);
alter table returns add primary key (return_id);
alter table reviews add primary key (review_id);

#Creating Foreign Keys Relationships
#Connecting orders table and customers table
alter table orders add constraint fk_orders_customers foreign key (customer_id) references customers (customer_id);

#Connecting order_items table and product table 
alter table order_items add constraint fk_items_products foreign key (product_id) references products(product_id);

#Connecting Orders table and Returns table
alter table returns add constraint fk_order_returns foreign key (order_id) references orders(order_id);

#Connecting reviews table and customers table 
alter table reviews add constraint fk_customer_review foreign key (customer_id) references customers(customer_id);

#Connecting reviews table and products table
alter table reviews add constraint fk_product_review foreign key (product_id) references products(product_id);

#Adding NOT NULL constraints
alter table orders modify order_date Date not null, modify customer_id varchar(50) not null;
desc orders;

alter table order_items  modify product_id varchar(50) not null, modify quantity int not null;
desc order_items;

alter table products modify product_name varchar (50) not null; 
desc products;

#SQL - DATA CLEANING 
#Checking NULL values
select * from customers where customer_id is null or customer_name is null or city is null or state is null or gender is null or age_group is null or signup_date is null or acquisition_channel is null;

select * from order_items where order_item_id is null or order_id is null or product_id is null or quantity is null or unit_price is null or discount_pct is null or item_total is null;
update order_items set order_id = "No order ID found" where order_id is null;

select * from orders where order_id is null or customer_id is null or order_date is null or order_status is null or payment_method is null or sales_channel is null or gross_amount is null or discount_amount is null or shipping_fee is null or final_amount is null or delivered_date is null;

select * from products where product_id is null or product_name is null or category is null or concern is null or skin_type is null or key_ingredient is null or size is null or mrp is null or cost_price is null or stock_qty is null or launch_date is null;

select * from returns where return_id is null or order_id is null or product_id is null or return_date is null or return_reason is null or refund_status is null;

select * from reviews where review_id is null or customer_id is null or product_id is null or order_id is null or rating is null or review_date is null;

#Checking duplicate records
select * from customers group by customer_id having count(*) > 1;
select * from order_items group by order_item_id having count(*) > 1;
select * from orders group by order_id having count(*) > 1;
select * from products group by product_id having count(*) > 1;
select *  from returns group by return_id having count(*) > 1;
select * from reviews group by review_id having count(*) > 1;
# Result  - No duplicates were found

#Identifying Incorrect or invalid values 
select * from order_items where quantity <= 0 or unit_price < 0 or discount_pct < 0 or discount_pct > 100;

select * from orders where gross_amount <=0 or  discount_amount <0 or shipping_fee < 0 or final_amount <=0 ;

select * from products where mrp < 0 or cost_price < 0 or stock_qty < 0 ;

select * from reviews where rating < 0 ;

#SQL - DATA ANALYSIS QUERIES 
#Aggregations and Filtering 
#What is the total revenue generated from skincare products?
select sum(item_total) as Total_Revenue from order_items;

#How many total orders were placed?
select count(*) as Total_orders from Orders;

#What is the average order value?
select avg(final_amount) as average_order_value from orders;

#Which 10 products have the highest prices?
select product_name, mrp from products order by mrp desc limit 10;

#How many orders are there under each order status?
select order_status, count(*) as total_orders from orders group by order_status;

#JOINS, Grouping and Conditional Statements
#Which product categories generate the highest revenue?
select products.category, sum(order_items.item_total) as Total_revenue from products inner join order_items on products.product_id = order_items.product_id group by products.category order by Total_revenue desc;

#Who are the top 10 customers based on total spending?
select orders.customer_id, sum(order_items.item_total) as Total_spending from orders inner join order_items on orders.order_id = order_items.order_id group by orders.customer_id order by Total_spending desc limit 10;

#Which products receive the highest average customer ratings?
select products.product_name, avg(reviews.rating) as Average_rating, count(reviews.review_id) as Total_Review from products inner join reviews on products.product_id = reviews.product_id group by products.product_name having count(reviews.review_id) >=3 order by Average_rating desc;

#Which products have the highest number of returns?
select products.product_id , products.product_name, count(returns.return_id) as Total_returns from products inner join returns on products.product_id = returns.product_id group by products.product_id, products.product_name order by Total_returns desc;

#How can customers be classified based on their spending?
select orders.customer_id, sum(order_items.item_total) as Total_spending, case when sum(order_items.item_total)>= 10000 then "High Value" when sum(order_items.item_total) >= 5000 then "Medium Value" else "Low Value" end as Customer_Category from orders inner join  order_items on orders.order_id = order_items.order_id group by orders.customer_id; 

#CTEs , Subqueries, Window Functions 
#Find the total spending of each customer using a CTE.
with CustomerSpending as (select orders.customer_id, sum(order_items.item_total) as Total_Spending from orders inner join order_items on orders.order_id = order_items.order_id group by orders.customer_id)
select * from CustomerSpending;

#Find products whose price is greater than the average product price.
select product_name, mrp from products where mrp > (select avg(mrp) from products);

#Find customers who have placed more orders than the average number of orders per customer.
select customer_id, count(*) as Total_orders from Orders group by customer_id having count(*) > (select avg(order_count) from (select count(*) as order_count from orders group by customer_id) as customer_orders);

#Rank products based on their prices.
select product_name, mrp, rank () over (order by mrp desc) as product_rank from products;

#INSIGHTS
#1. The business generated a total revenue of 1175350 from 1099 orders with an average order value of approximately 965.33, indicating overall sales performance.
#2. Out of 1099 orders, 1020 orders were delivered and 79 were returned , showing majority of orders were successfully delivered.
#3. Granactive Retinoid 2% serum and hair growth serum were identified as the highest priced products with an MRP of 799 each.
#4. The serum category generated the highest revenue of 540249.75 making it the leading revenue generating product category.
#5. Customer ID C0470 was identified as the highest spending customer.
#6. Vitamin B5 Moisturizer received the highest number of reviews with 26 customers reviews making it an important product for customers feedback analysis. 
#7. Alpha Arbutin 2% serum recorded the highest number of returns with 9 returns indicating product that may require further investigation.

#Recommendations 
#1.Focus on promoting the serum category through discounts, special offers and combination offers to increase revenue.
#2.Offer special discounts and rewards to regular customers to encourage them to continue purchasing.
#3.Investigate the reason for Alpha Arbutin 2% serum returns and improve product quality and descriptions to reduce returns. 