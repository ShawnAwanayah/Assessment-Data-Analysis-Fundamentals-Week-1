-- A query that creates or replaces a user-defined SQL function, count_vowels

-- The function should accept a string and return an integer representing the number of vowels in the string

-- Y should be counted as a vowel

-- Vowels are not case-sensitive

create or replace function count_vowels (text)
returns int
immutable 
as $$
    select count(*) as count_of_multiple_orders
from (
    select count()
    from order_details
    group by order_id
    having count(product_id) >= 2
) as mult_orders;

