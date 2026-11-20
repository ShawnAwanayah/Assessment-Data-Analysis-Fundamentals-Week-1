-- A query that displays the average product price (average_price) for each category from each supplier when the category name contains the letter 'm' (case-insensitive).

-- The columns should be supplier, category, average_price.

-- average_price should be an integer.

-- Results should be sorted alphabetically by supplier and category.

select s.company_name as supplier, c.category_name as category, round(avg(p.unit_price)) as average_price
from products p
join suppliers s
on s.supplier_id  = p.supplier_id
join categories c on c.category_id = p.category_id
where c.category_name ilike '%m%'
group by s.company_name, c.category_name
order by s.company_name, category;