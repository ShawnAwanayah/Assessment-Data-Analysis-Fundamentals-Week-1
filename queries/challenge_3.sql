-- A query that displays category_name and product_name only for each product where the product name begins with "S".

-- Results should be ordered alphabetically by category_name and product_name

select c.category_name, p.product_name
from products p
join categories c on c.category_id = p.category_id
where p.product_name like 'S%'
order by c.category_name, product_name;

