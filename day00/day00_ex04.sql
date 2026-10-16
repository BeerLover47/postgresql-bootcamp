-- =============================================================================
-- Exercise 04: String Concatenation and Literal Escaping
-- Task: Return a single calculated column 'person_information' formatted as:
--       "name (age:16,gender:'female',address:'Moscow')"
--       Sorted ascending by person_information.
-- Concept: String functions (concat or ||) and SQL quote escaping ('').
-- =============================================================================

SELECT 
    concat(
        name, 
        ' (age:', age, 
        ',gender:''', gender, 
        ''',address:''', address, ''')'
    ) AS person_information
FROM person
ORDER BY person_information ASC;

