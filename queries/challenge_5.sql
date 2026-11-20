-- A query that displays the five most expensive products supplied by suppliers based in London or Tokyo.

-- The columns should be product_name and unit_price only.

-- Results should be sorted in descending order of price

select p.product_name, p.unit_price
from products p
join suppliers s on s.supplier_id = p.supplier_id
where s.city = 'London' or s.city = 'Tokyo'
order by p.unit_price desc
limit 5;
