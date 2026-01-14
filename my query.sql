-- SQL Retail Sales Analysis - p1
create database sql_project_p1;
use sql_project_p1;

-- Create Table 
drop table if exists retail_sales;
create table retail_sales
(
                 transactions_id int primary key,	
                 sale_date date,
                 sale_time time,
	             customer_id int,
	             gender varchar(15),
	             age int,
	             category varchar(15),
	             quantiy int,
	             price_per_unit float,
				cogs float,
	            total_sale float
);

select * from retail_sales limit 10;

select count(*) from retail_sales;

-- Data Cleaning
-- To check Null Values
select * from retail_sales where transactions_id is null;

select * from retail_sales where transactions_id is null;

select * from retail_sales
where
     transactions_id is null
     or
     sale_date is null
     or
     sale_time is null
     or
     customer_id is null
     or
     gender is null
     or
     age is null
     or
     category is null
     or
     quantiy is null
     or
     price_per_unit is null
     or
     cogs is null
     or
     total_sale is null;
     
-- Query to delete Null rows

delete from retail_sales
where
     transactions_id is null
     or
     sale_date is null
     or
     sale_time is null
     or
     customer_id is null
     or
     gender is null
     or
     age is null
     or
     category is null
     or
     quantiy is null
     or
     price_per_unit is null
     or
     cogs is null
     or
     total_sale is null;
     
-- Data Exploration
-- How many sales we have or records we have?
select count(*) as total_sales from retail_sales;

-- how many unique customers we have?
select count(distinct customer_id) as total_customers from retail_sales;

-- how many category we have?
select count(distinct category) as category_count from retail_sales;
select distinct category from retail_sales;







