SQL DATA ANALYSIS PROJECT

TITLE : D2C Skincare E-commerce Analytics Using SQL

PROJECT OVERVIEW :

This project focuses on analyzing a D2C skincare e-commerce business using SQL. The objective is to understand sales performance, customer purchasing behaviour, product performance, customer reviews and product returns.
SQL is used to clean, organize and analyze the data to generate meaningful business insights and recommendations.

PROBLEM STATEMENT :

The skincare business needs to understand its sales performance, identify high-performing products and valuable customers and investigate product returns.

This project addresses the following business questions:

•	What is the total revenue and average order value?

•	Which product categories generate the highest revenue?

•	Who are the top-spending customers?

•	Which products receive the highest customer ratings?

•	Which products have the highest number of returns?

•	How can customers be segmented based on their spending?

•	What is the overall order delivery performance?

DATASET :

Dataset Name: D2C Skincare E-commerce Analytics Dataset

Source: Kaggle

Dataset Link: https://www.kaggle.com/datasets/kaushalvyas16/d2c-skincare-e-commerce-analytics-dataset 

The dataset consists of six CSV files representing different aspects of the skincare e-commerce business.

DATASET TABLES

1.	Customers 

2.	Orders

3.	Order_items

4.	Products

5.	Returns

6.	Reviews


DATABASE SCHEMAS 

The project uses a relational database with six tables.

Primary Keys and Relationships:

•	Customers – customer_id (Primary Key)

•	Orders – order_id (Primary Key)

•	Order_Items – order_items_id  (Primary Key)

•	Products –product_id (Primary Key)

•	Returns – return_id (Primary Key)

•	Reviews – review_id (Primary Key)

Foreign Key Relationships:

•	Orders → Customers

•	Order_Items → Products

•	Returns → Orders

•	Reviews → Customers

•	Reviews → Products

ER Diagram:

<img width="706" height="385" alt="ER Diagram" src="https://github.com/user-attachments/assets/1a0c18ce-6b9e-45de-b623-05e2ffe4d9c7" />

DATA CLEANING AND PREPARATION :

The following data cleaning operations were performed using SQL:

•	Modified column data types for accurate data handling.

•	Checked and handled NULL values.

•	Identified duplicate records.

•	Checked invalid values in quantity, price, discounts and ratings.

•	Updated missing order IDs in the Order_Items table.

•	Created primary key and foreign key constraints.

•	Applied NOT NULL constraints to important columns.


SQL CONCEPT AND TECHNIQUE USED :

•	Database Creation and Selection

•	ALTER TABLE and Data Type Modification

•	Primary Keys and Foreign Keys

•	Data Cleaning and NULL Handling

•	Aggregate Functions (SUM, COUNT, AVG)

•	Filtering and Sorting (WHERE, ORDER BY, LIMIT)

•	GROUP BY and HAVING

•	Joins (INNER JOIN)

•	CASE Statements

•	Common Table Expressions (CTEs)

•	Subqueries

•	Window Functions (RANK)


KEY FINDINGS :

1.	The business generated a total revenue of 1175350 from 1099 orders with an average order value of approximately 965.33, indicating overall sales performance.

2.	Out of 1099 orders, 1020 orders were delivered and 79 were returned , showing majority of orders were successfully delivered.

3.	Granactive Retinoid 2% serum and hair growth serum were identified as the highest priced products with an MRP of 799 each.

4.	The serum category generated the highest revenue of 540249.75 making it the leading revenue generating product category.alter

5.	Customer ID C0470 was identified as the highest spending customer.

6.	Vitamin B5 Moisturizer received the highest number of reviews with 26 customers reviews making it an important product for customers feedback analysis. 

7.	Alpha Arbutin 2% serum recorded the highest number of returns with 9 returns indicating product that may require further investigation.

BUSINESS RECOMMENDATIONS :

1.	Focus on promoting the serum category through discounts, special offers and combination offers to increase revenue.

2.	Offer special discounts and rewards to regular customers to encourage them to continue purchasing.

3.	Investigate the reason for Alpha Arbutin 2% serum returns and improve product quality and descriptions to reduce returns.

TOOLS USED :

•	MySQL

•	Kaggle: Dataset source.

•	GitHub

PROJECT FILES : 

D2C Skincare E-commerce Analytics 
DATA : 

Customers.csv

Orders.csv

Order_Items.csv

Products.csv

Returns.csv

Reviews.csv

SQL FILE : D2C Skincare E-commerce analytics.sql

ER Diagram : ER Diagram.png

CONCLUSION :

This SQL project demonstrates how relational databases and SQL queries can be used to analyze e-commerce business data. The analysis provides insights into revenue generation, customer spending, product performance, customer feedback and product returns, helping the business make better data-driven decisions.

