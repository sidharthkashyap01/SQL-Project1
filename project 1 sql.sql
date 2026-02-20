------sql retaiils analaysis - p1
create database sql_project_p2;





drop table if exists retails_sales;
create table retails_sales
( transaction_id INT primary key,
sale_date DATE,
sale_time TIME,
customer_id INT,
gender VARCHAR (15),
age INT,
category varchar(15),
quantity INT,
price_per_unit float,
cogs float,
total_sale float
)
select from retails_sales limit 100


select * from retails_sales
where transaction_id is null

select * from retails_sales
where sale_time is null


select * from retails_sales
where
transaction_id is null
or 
sale_date is null
or
sale_time is null
or 
gender is null
or
category is null
or 
 quantity is null 
or
cogs is null
or 
total_sale is null

select * from retails_sales



-----data cleaning-----------
delete from retails_sales where 
transaction_id is null
or 
sale_date is null
or
sale_time is null
or 
gender is null
or
category is null
or 
 quantity is null 
or
cogs is null
or 
total_sale is null




---- how many sales we have?----
select count (*)  total_sales from retails_sales

-----how many unique customerv & category we have ?------


select count(distinct customer_id) as total_sales from retails_sales
 
-----data analysis & business key problem & answers-----

---Q.1 write a sql query to retrieve all columns for sales made on 2022-11-05
select * 
from retails_sales 
where sale_date = '2022-11-05';
-----Q.2 write a sql query to retrive all transaction where the category is 'clothing' and the quantity sold is more than 4 in the month of nov-2022

select
category,sum(quantity) from retails_sales where category= 'Clothing'
group by 1
 
select * from retails_sales 
where category='Clothing'
and
to_char(sale_date,'yyyy-MM') = '2022-11'
and quantity >= 4
Q.3 write sql query to calculate the total (total_sale) for each category.-----

select 
category, 
sum(total_sale) as net_sale,
count(*) total_orders from retails_sales group by 1
-----q.4 write  asql query to find the average age of customer who purchased items from the 'beauty' category.

select round(avg(age),2) as avg_age from retails_sales where category = 'Beauty' 

-----q.5 write a sql query to find all transaction where the toatal_sale is greater than 1000

select * from retails_sales
where total_sale >1000
----q.6 write a sql query to find the total number of transaction (transaction_id) made by each in each category
select 
category,
gender,
count(*) as total_transaction
from retails_sales 
group by category ,
gender
order by 1
-------Q.7. write a sql query to calculate the average sle for each month. find out best selling month in each year
select year,
month,
avg_sales
from(
select 
extract (year from sale_date)as year,
extract(month from sale_date) as month,  
avg(total_sale) as avg_sales,
rank()over(partition by extract(year from sale_date)order by avg(total_sale)desc) as rank
from retails_salesselect 
extract (year from sale_date)as year,
extract(month from sale_date) as month,  
avg(total_sale) as avg_sales,
rank()over(partition by extract(year from sale_date)order by avg(total_sale)desc) as rank
from retails_sales
group by 1,2 
group by 1,2 )as t1
where rank = 1
---------Q.8. write a sql query to find  5 customer based on the highesttotal sales----
    select 
    customer_id,
    sum(total_sale)as total_sales
	from retails_sales
	group by 1
	order by 2 desc
	limit 5
------Q.9 write a sql query to find the number of unique customer who purchased item from each category---
select 
category, count( distinct customer_id) as unique_customer
from retails_sales
group by category

-----Q.10. write a sql to create each shift and number of order(example morning<=12, afternoon between 12 &17, evening>17)
with hourly_sale
as(
select * ,
case 
when extract (hour from sale_time) < 12 then 'morning'
when extract(hour from sale_time) between 12 and 17 Then 'afternoon'
else 'evening' 
end as shift  
from retails_sales)

select shift, count (*) total_orders
from hourly_sale
group by shift
---- end of project----

