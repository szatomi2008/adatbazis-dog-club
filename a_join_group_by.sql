USE dog_club;

SELECT d.name AS kutya, d.breed AS fajta, o.name AS gazda
FROM dogs d
INNER JOIN owners o ON o.id = d.owner_id
ORDER BY o.name;

SELECT d.name AS kutya, d.breed AS fajta, d.born_at AS szuletesi_datum
FROM dogs d
LEFT JOIN owners o ON o.id = d.owner_id
WHERE o.id IS NULL
ORDER BY d.born_at ASC;

SELECT o.name AS gazda, COUNT(d.id) AS kutyak_szama
FROM owners o
LEFT JOIN dogs d ON d.owner_id = o.id
GROUP BY o.id, o.name
ORDER BY kutyak_szama DESC, o.name ASC;

SELECT breed AS fajta, ROUND(AVG(TIMESTAMPDIFF(YEAR, born_at, CURDATE())), 1) AS atlag_eletkor
FROM dogs
WHERE breed IS NOT NULL
GROUP BY breed
HAVING COUNT(*) >= 2
ORDER BY atlag_eletkor DESC;

SELECT d.name AS kutya, d.breed AS fajta, o.name AS gazda
FROM dogs d
LEFT JOIN owners o ON o.id = d.owner_id
WHERE d.adopted_at IS NULL;
