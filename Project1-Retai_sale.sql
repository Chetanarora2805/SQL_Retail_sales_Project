DROP TABLE IF EXISTS retail_sales;
create table retail_sales
(
transactions_id INT PRIMARY KEY,
sale_date DATE,
sale_time TIME,
customer_id INT,
gender VARCHAR (15),
age	INT,
category VARCHAR (15),
quantiy INT,
price_per_unit FLOAT,
cogs FLOAT,
total_sale FLOAT
);

select * from retail_sales
WHERE transactions_id IS NULL
OR transactions_id  IS NULL
OR sale_date IS NULL
OR sale_time  IS NULL
OR customer_id  IS NULL
OR gender  IS NULL
OR age	 IS NULL
OR category  IS NULL
OR quantiy IS NULL
OR price_per_unit  IS NULL
OR cogs  IS NULL
OR total_sale IS NULL;

DELETE FROM  retail_sales
WHERE transactions_id IS NULL
OR transactions_id  IS NULL
OR sale_date IS NULL
OR sale_time  IS NULL
OR customer_id  IS NULL
OR gender  IS NULL
OR age	 IS NULL
OR category  IS NULL
OR quantiy IS NULL
OR price_per_unit  IS NULL
OR cogs  IS NULL
OR total_sale IS NULL;

--Data Exploration
--How Many sales we have?
--How many unique Cutomers do we have ?
--How many Category do we have ?

--Business key problems 

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05

Select * from retail_sales
where sale_date = '2022-11-05';

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022

SELECT * FROM retail_sales
WHERE category ='Clothing'
AND quantiy >= 4 
AND TO_char(sale_date,'YYYY-MM') = '2022-11';

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.

SELECT DISTINCT category,
sum(total_sale) AS net_sale,
Count (*) as total_order
from retail_sales
Group by category
Order by category Desc;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
Select
	 Round(AVG(age),2) Avg_age ,
	   category
From retail_sales	   
	Where category = 'Beauty'
	Group by category;


-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
Select * from retail_sales
where total_sale >=1000


-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
Select 
				gender,
				category,
				Count(transactions_id) as Total_count
				From retail_sales
				Group by
				gender,
				category
				Order by category DESC;

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
Select year,
       month,
	   avg_sale,
	   r1
	   From
(
Select extract(month from sale_date) as month,
	   extract(year from sale_date) as Year,
	   avg(total_sale) avg_sale,
	   Rank() over (PARTITION  by extract(year from sale_date) order by avg(total_sale) DESC 
	   ) as r1
From retail_sales
Group by 1,2
) as t1
Where r1 =1 


-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 

SELECT *
FROM (
    SELECT customer_id,
           SUM(total_sale) AS total_sales,
         RANK() OVER (ORDER BY SUM(total_sale) DESC) AS rank_1
    FROM retail_sales
    GROUP BY customer_id
) ranked_customers
WHERE rank_1 <= 5;



-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.

Select category,
	   count (Distinct customer_id) as count
 from retail_sales
 Group by 1
order by count DESC;

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
Select * from retail_sales


With shift_hour 
AS (select *,
    case 
	    when extract(HOUR FROM sale_time)< 12 then 'Morning'
		when extract(HOUR FROM sale_time) Between 12 and  17 then 'Afternoon'
		else 'Evening'
		END as shift
From retail_sales
)
select shift,
	   count (*) as orders
from shift_hour
group by shift

