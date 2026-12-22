create database Blinkit_Store ;

use Blinkit_Store ;

select * from blinkit_data ;


-- Q1 Calculate total revenue, total orders, total quantity sold and average order value. 

select sum(Total_Sales) as Total_Revenue , count(Order_ID) as Total_Orders , sum(Quantity) as Total_quantity ,
round(sum(Total_Sales) / count(distinct Order_ID),2) as Average_sold
from blinkit_data ;

-- Q2 Identify the top 5 cities generating the highest revenue. 

select City , sum(Total_Sales) As Total_Sales
from  blinkit_data 
group by city
order by Total_Sales
limit 5 ;

-- Q3 Identify the top products based on quantity sold and revenue. 

select Product_Name , sum(Quantity) As Total_Quantity , sum(Total_Sales) as Total_Sales
from blinkit_data 
group by Product_Name 
order by Total_Quantity desc    , Total_Sales desc 
limit 10 ;

-- Q4 Find the customers contributing the highest revenue.

select Customer_Name ,Customer_ID ,  Sum(Total_Sales) As Total_Spending , count(Order_ID) As Total_orders
from blinkit_data 
group by Customer_Name , Customer_ID 
order by Total_Spending desc  
limit 10 ;

-- Q5 Find customers who placed more than 3 orders and calculate their spending. 

select Order_ID , Customer_Name , sum(Total_Sales) As Total_Spending
from blinkit_data 
group by Order_ID ,Customer_Name 
having count(Order_ID) > 3 
order by  Total_Spending desc ;

-- Q6 Identify customers who experienced cancelled or returned orders. 

select Customer_Name , Order_Status ,
count(Order_ID) As Total_Orders ,
sum(Total_Sales) as Total_Sales
from blinkit_data 
where Order_Status in ('cancelled' , 'returned' )
group by Customer_Name , Order_Status 
order by Total_Sales desc ;













