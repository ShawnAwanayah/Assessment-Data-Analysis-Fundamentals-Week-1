-- A query that displays the category_name and total count of products (num_products) for each category.

-- Results should be sorted  in descending order by count, with any ties sorted by descending order of category name.

select c.category_name, count(p.product_id) as num_products
from categories c
join products p on p.category_id = c.category_id
group by c.category_id, category_name
order by count(p.product_id) desc, c.category_name desc;