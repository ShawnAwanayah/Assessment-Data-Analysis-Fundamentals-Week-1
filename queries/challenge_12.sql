-- A query that returns details on the difference in price between individual orders (including discount) and the standard warehouse price

-- Products have a standard price, but an additional percentage discount may be applied to the product total

-- The columns should be order_id, expected_price, actual_price, and price_difference

-- Only the top five rows (in descending order of price_difference) should be displayed

-- All values should be rounded to 2 d.p. for display (but otherwise kept at full precision)

with order_prices as (
    select od.order_id, sum(p.unit_price * od.quantity) as expected_price, sum(od.unit_price * od.quantity) * (1 - od.discount) as actual_price
    from order_details od
    join products p
    on p.product_id = od.product_id
    group by od.order_id, od.discount
)
select order_id, round(expected_price) as expected_price, round(actual_price,2) as actual_price, round(expected_price - actual_price) as price_difference
from order_prices
order by price_difference desc
limit 5;
