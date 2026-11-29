SELECT person.name, COUNT(*) AS count_of_visits FROM person_visits
JOIN person ON person.id = person_visits.person_id
GROUP BY name
ORDER BY count_of_visits DESC, name ASC LIMIT 4;