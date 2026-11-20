-- A query that creates or replaces a VIEW, customer_summary, containing an overview of all customers with more than 15 orders

-- The view should have columns company, city, and total_orders only

-- Rows should be sorted in ascending order by the date of the customer's earliest order
 create or replace view customer_summary as
 select c.company_name as company, c.city, count(*) as total_orders
 from customers c
 join orders o
 on c.customer_id = o.customer_id
 group by c.customer_id, c.company_name, c.city
 having count(*) > 15
 order by min(o.order_date) asc;