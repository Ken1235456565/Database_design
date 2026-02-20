-- ========================================================================================
-- LAB - 2
-- ~~~~~~~ 
-- Reference : SQL Queries for mere mortals

-- Download database from : https://www.informit.com/store/sql-queries-for-mere-mortals-a-hands-on-guide-to-data-9780321992475
-- Path : AddisonWesley/SQLQFMM3/MySQL/SQLScripts

-- Back up the schema and tables 
--          for file in *.SQL; do
-- 				mysql -u root -p < "$file"
-- 			done
-- Note : ignore error related to procedures creation


-- ========================================================================================
show databases;
use salesordermodify;
show tables;

-- ============================================
-- Sales Orders Database
-- 		SalesOrdersModify
-- ============================================

-- 1. What is the average retail price of a mountain bike
select avg(RetailPrice) as average_retail_price 
from SalesOrdersModify.Products 
where ProductName like '%mountain%';








-- 2. What was the date of our most recent order
SELECT max(orderDate) as max_order_date FROM SalesOrdersModify.Orders;










-- 3. What was the total amount for order number 8
SELECT orderTotal as totalAmount
FROM SalesOrdersModify.Orders
where orderNumber = 8;










-- 4. Show me each vendor and the average by vendor of the number of days to deliver products
SELECT vendorID, avg(daystodeliver) as avg
FROM SalesOrdersModify.Product_Vendors
group by 1;










-- 5. Display for each product the product number and the total sales
SELECT productNumber, sum(QuotedPrice*quantityOrdered) as total_price
FROM SalesOrdersModify.Order_Details
group by productNumber;










-- 6. List all vendors(number) and the count of products sold by each vendor
SELECT vendorID, count(distinct productNumber) as count_of_products
FROM SalesOrdersModify.Product_Vendors
group by vendorID;












-- ============================================
-- Entertainment Agency Database
-- ============================================

-- 1. What is the average salary of a booking agents
SELECT avg(salary) as avg_salary
FROM EntertainmentAgencyModify.Agents;









-- 2. Show each agent’s ID, the sum of the contract price for the engagements booked
SELECT agentid, sum(contractPrice) as total_contract_price 
FROM EntertainmentAgencyModify.Engagements
group by agentID;









-- 3. Find the total contract price per customer for engagements that started in 2012.
SELECT customerID, sum(contractPrice) as total_contract_price
FROM EntertainmentAgencyModify.Engagements
where year(startDate) = 2012
group by 1;









-- 4. Find the number of engagements per agent where the engagements lasted more than 7 days

SELECT agentID, count(distinct EngagementNumber)
FROM EntertainmentAgencyModify.Engagements
where DATEDIFF(endDate, startDate)  > 7
group by agentID









-- 5. Find the total number of engagements per entertainer where the contract price was more than $100.
--    Show only enterntainer ID with count more than or equal to 10.
SELECT EntertainerId, count(distinct EngagementNumber) as total_number_of_engagements
FROM EntertainmentAgencyModify.Engagements
where contractPrice > 100
group by entertainerID
having total_number_of_engagements;








-- 6. Find customers who have spent more than $10,000 in total contracts and 
--    participated in engagements lasting more than 3 days.

-- customers total price where engagementsw were more than 3 days
SELECT customerID, sum(contractPrice) as total_price 
FROM EntertainmentAgencyModify.Engagements
where datediff(endDate, startDate) > 3
group by 1
having total_price > 10000;






