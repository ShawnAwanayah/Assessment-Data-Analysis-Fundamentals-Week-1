-- A query that displays the name of the third most expensive product(s) for each category.

-- The columns should be category_name, product_name.

-- Results should be sorted alphabetically by category.

with expensive as (
    select c.category_name, p.product_name, dense_rank() over (partition by c.category_id order by p.unit_price desc) as price_rank
    from products p
    join categories c
    on c.category_id = p.category_id
)
select category_name, product_name
from expensive
where price_rank = 3
order by category_name, product_name;