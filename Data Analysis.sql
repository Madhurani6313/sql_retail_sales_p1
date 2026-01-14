-- Data Analysis & Business key Problem & Answers
-- 1. write a sql query to retrive all columns for sales made on '2022-11-05'
use sql_project_p1;
select * from retail_sales where sale_date='2022-11-05';

-- to find the count of sale
select count(sale_date) from retail_sales where sale_date='2022-11-05';

-- 2. write a sql query to retrive all transations where the category is 'clothing' and the quantity sold is more than 4 in the month of Nov-2022

select 
*
from retail_sales
where
	category='Clothing'
	and
   to_char(sale_date,'YYYY-MM')='2022-11'
   And
   quantiy=4;
   
   
-- 3. Write a sql query to calculate the total sale(total_sale) for each category.
select 
     category,
	 sum(total_sale) as net_sale, 
     count(*) as total_orders
from retail_sales
 group by category;
 
 
-- 4. write a sql query to find the average age of customers who purchased items from the 'Beauty' category.
select
      round(avg(age),2) as Average_age
from retail_sales
where
category='Beauty';

-- 5. write a sql query to find all transactions where the total_sale is greater than 1000
select
	*
from retail_sales
where 
total_sale>1000;

-- 6. write a sql query to find the total number of transcations (transcation_id) made by each gender in each category.

select
    category,
	gender,
     count(*) as transaction_count
    from retail_sales
group by category,gender
order by 1;

-- 7. write a sql query to calculate the average sale for each month.find out best selling month in each year.

select
	year(sale_date) as year,
	month(sale_date) as month,
	round(avg(total_sale),2) as avg_sale
from retail_sales
group by 1,2
order by 1,3 desc;

-- To Find rank 
select * from (
select
	year(sale_date) as year,
	month(sale_date) as month,
	round(avg(total_sale),2) as avg_sale,
    rank() over(partition by year(sale_date) order by avg(total_sale) desc) as rank
from retail_sales
group by 1,2) as t1
where rank = 1;

-- order by 1,3 desc;

-- Q.8 write a sql query to find the top 5 customers based on the highest total sales
select
	 customer_id,
     sum(total_sale) as highest_total_sale
from retail_sales
group by 1
order by 2 desc
limit 5;

-- Q.9 write a sql query to find the number of unique customers who purchased items from each category.
select
	  category,
      count( distinct customer_id) as count_unique_ct
from retail_sales
group by 1;

-- Q.10  write a sql query to create each shift and number of orders (Example Morning<12, Afternoon between 12 & 17, Evening>17)

select hour(current_time);
select minute(current_time);
select second(current_time);

with hourly_sale
as
(
select *,
      CASE
			when  hour(sale_time) <12 then 'Morning'
			when hour(sale_time) between 12 and 17 then 'Afternoon'
			else 'Evening'
			end as shift
from retail_sales
)

select
		shift,
		count(*) as total_orders
 from hourly_sale
group by shift;

 
-- End of Project
 

