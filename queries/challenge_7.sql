-- A query that displays the number of orders that involved 2 or more products

-- The column should be called count_of_multiple_orders

select count(*) as count_of_multiple_orders
from (
    select order_id
    from order_details
    group by order_id
    having count(product_id) >= 2
) as mult_orders;