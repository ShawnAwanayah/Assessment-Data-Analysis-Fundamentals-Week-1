-- A query that creates or replaces a user-defined SQL function, count_vowels

-- The function should accept a string and return an integer representing the number of vowels in the string

-- Y should be counted as a vowel

-- Vowels are not case-sensitive

create or replace function count_vowels (string str)
returns int
immutable 
as $$
    count = 0
    for letter in string:
        if letter.lower() in ['a','e','i','o','u','y']:
            count += 1
    return count
$$ language plypythonu;

