USE dog_club;

SELECT
    name AS kutya,
    weight_kg AS suly,
    ROUND(weight_kg / (SELECT SUM(weight_kg) FROM dogs) * 100, 2) AS suly_szazalek
FROM dogs
ORDER BY weight_kg DESC;

SELECT
    name AS kutya,
    TIMESTAMPDIFF(MONTH, born_at, CURDATE()) AS eletkor_honap,
    ROUND(
        LEAST(TIMESTAMPDIFF(YEAR, born_at, CURDATE()), 2) * 10.5
        + GREATEST(TIMESTAMPDIFF(YEAR, born_at, CURDATE()) - 2, 0) * 4,
        1
    ) AS kutyaev
FROM dogs
ORDER BY eletkor_honap DESC;

SELECT
    name AS kutya,
    DATEDIFF(adopted_at, born_at) AS napok,
    ROUND(DATEDIFF(adopted_at, born_at) / 7, 1) AS hetek
FROM dogs
WHERE adopted_at IS NOT NULL
ORDER BY hetek ASC;

SELECT
    o.city AS varos,
    COUNT(d.id) AS kutyak_szama,
    SUM(d.weight_kg) AS osszsuly,
    ROUND(AVG(d.weight_kg), 2) AS atlagsuly
FROM owners o
INNER JOIN dogs d ON d.owner_id = o.id
GROUP BY o.city
HAVING COUNT(d.id) >= 2;

SELECT
    ROUND(SUM(is_girl = 0) / COUNT(*) * 100, 2) AS fiuk_szazalek,
    ROUND(SUM(is_girl = 1) / COUNT(*) * 100, 2) AS lanyok_szazalek,
    COUNT(*) AS osszes_kutya
FROM dogs;
