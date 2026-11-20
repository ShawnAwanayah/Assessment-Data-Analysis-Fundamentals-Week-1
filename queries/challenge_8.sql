-- A query that displays the first ten orders where the total price is more than the price of the most expensive product in the database.

-- The columns should be order_id and total_price only.

-- total_price should be displayed as an integer.

-- Results should be ordered by descending order_id

-- When calculating the order price, ignore any discounts and use the warehouse-standard price for the products only

select od.order_id, round(sum(p.unit_price * od.quantity)) as total_price
from order_details od
join products p
on p.product_id = od.product_id
group by od.order_id
having round(sum(p.unit_price * od.quantity)) > (select max(unit_price) from products)
order by od.order_id desc
limit 10;