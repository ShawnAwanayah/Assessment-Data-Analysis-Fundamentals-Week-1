-- A query that displays the percentage of orders that had *any* discount applied.

-- The only column should be 'percentage_discounted'

-- The percentage should be rounded to 2 d.p.

select round(100*sum(case when discount != 0 then 1 else 0 end)/count(*),2) as percentage_discounted
from order_details;