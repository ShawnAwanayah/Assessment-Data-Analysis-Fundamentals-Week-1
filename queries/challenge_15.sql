-- A query that creates or replaces a user-defined SQL function, count_vowels

-- The function should accept a string and return an integer representing the number of vowels in the string

-- Y should be counted as a vowel

-- Vowels are not case-sensitive

create or replace function count_vowels (text)
returns int
immutable 
as $$
    select 
        trim('bcdfghjklmnpqrstvwxz' from $1)
$$ language sql;

