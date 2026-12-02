USE dog_club;

SELECT name AS kutya, weight_kg AS suly
FROM dogs
WHERE weight_kg > (SELECT AVG(weight_kg) FROM dogs)
ORDER BY weight_kg DESC;

SELECT name AS kutya, breed AS fajta
FROM dogs
WHERE owner_id IN (SELECT id FROM owners WHERE city = 'Budapest');

SELECT o.name AS gazda, COUNT(d.id) AS kutyak_szama
FROM owners o
LEFT JOIN dogs d ON d.owner_id = o.id
GROUP BY o.id, o.name
HAVING COUNT(d.id) > (
    SELECT MIN(darab)
    FROM (
        SELECT COUNT(d2.id) AS darab
        FROM owners o2
        LEFT JOIN dogs d2 ON d2.owner_id = o2.id
        GROUP BY o2.id
    ) AS gazdankent
);

SELECT name AS gazda, city AS varos
FROM owners
WHERE id = (SELECT owner_id FROM dogs ORDER BY born_at DESC LIMIT 1);

SELECT o.name AS gazda, o.email, o.city AS varos
FROM owners o
WHERE NOT EXISTS (SELECT 1 FROM dogs d WHERE d.owner_id = o.id);
