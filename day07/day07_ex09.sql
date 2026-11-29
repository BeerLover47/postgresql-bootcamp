WITH person_comparison AS
  (SELECT address,
          ROUND(MAX(age)::numeric - (MIN(age)::numeric / MAX(age)::numeric), 2) AS formula,
          ROUND(AVG(age), 2) AS average
   FROM person
   GROUP BY address)
SELECT *,
       formula > average AS comparison
FROM person_comparison
ORDER BY address;