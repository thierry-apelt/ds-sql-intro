SELECT *
FROM pets
LIMIT 10;

SELECT *
FROM owners o 
LIMIT 10;

SELECT count(*)
FROM pets;

SELECT count(*)
FROM owners;

SELECT
    (SELECT COUNT(*) FROM pets)   AS total_pets,
    (SELECT COUNT(*) FROM owners) AS total_owners;

SELECT name, COUNT(*) AS name_count
FROM pets
GROUP BY "name" 
ORDER BY name_count desc;

SELECT name, COUNT(*) AS name_count
FROM pets
GROUP BY "name" 
ORDER BY name_count asc;

SELECT name, COUNT(*) AS name_count
FROM pets
GROUP BY name
HAVING COUNT(*) = (
    SELECT MIN(cnt)
    FROM (
        SELECT COUNT(*) AS cnt
        FROM pets
        GROUP BY name
    ) AS counts
);

SELECT name, COUNT(*) AS name_count
FROM pets
GROUP BY name
HAVING COUNT(*) = (
    SELECT MAX(cnt)
    FROM (
        SELECT COUNT(*) AS cnt
        FROM pets
        GROUP BY name
    ) AS counts
);

SELECT PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY cnt) AS median_count
FROM (
    SELECT COUNT(*) AS cnt
    FROM pets
    GROUP BY name
) AS counts;

SELECT kind
FROM pets;

SELECT kind, COUNT(*) AS pet_count
FROM pets
GROUP BY kind
ORDER BY pet_count DESC;

SELECT gender, COUNT(*) AS pet_count
FROM pets
GROUP BY gender
ORDER BY pet_count DESC;

SELECT gender, kind, COUNT(*) AS pet_count
FROM pets
GROUP BY gender, kind
ORDER BY pet_count DESC;

SELECT AVG(age) AS average_age
FROM pets;

SELECT PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY cnt) AS median_count
FROM (
    SELECT COUNT(*) AS cnt
    FROM pets
    GROUP BY age
) AS counts;

SELECT kind, ROUND(AVG(age), 2) AS average_age
FROM pets
GROUP BY kind
ORDER BY average_age DESC;

SELECT ownerid, COUNT(*) AS pet_count
FROM pets
GROUP BY ownerid
HAVING COUNT(*) > 1
ORDER BY pet_count DESC;

SELECT ownerid, COUNT(*) AS pet_count, ARRAY_AGG(kind) AS pet_kinds
FROM pets
GROUP BY ownerid
HAVING COUNT(*) > 1
ORDER BY pet_count DESC;

SELECT p.name AS pet_name, p.kind, o.name AS owner_name
FROM pets AS p
INNER JOIN owners AS o
    ON p.name = o.name;

SELECT COUNT(*) FROM pets   WHERE name = 'Bruce';
SELECT COUNT(*) FROM owners WHERE name = 'Bruce';

