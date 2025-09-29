SELECT * FROM regions;
SELECT * FROM species;
SELECT * FROM climate;
SELECT * FROM observations;
-- NIVEL 1
-- 1. Primeras 10 observaciones
SELECT * 
FROM observations
LIMIT 10;

-- 2. Identificadores de región únicos
SELECT DISTINCT region_id 
FROM observations;

-- 3. Número de especies distintas observadas
SELECT COUNT(DISTINCT species_id) AS total_species
FROM observations;

-- 4. Observaciones en la región con id = 2
SELECT COUNT(*) AS total_observations_region_2
FROM observations
WHERE region_id = 2;

-- 5. Observaciones del día 1998-08-08
SELECT COUNT(*) AS observations_on_date
FROM observations
WHERE observation_date = '1998-08-08';
-- NIVEL 2
-- 6. Región con más observaciones
SELECT region_id, COUNT(*) AS total_observations
FROM observations
GROUP BY region_id
ORDER BY total_observations DESC
LIMIT 1;

-- 7. Los 5 species_id más frecuentes
SELECT species_id, COUNT(*) AS total
FROM observations
GROUP BY species_id
ORDER BY total DESC
LIMIT 5;
-- 8. Especies con menos de 5 registros
SELECT species_id, COUNT(*) AS total
FROM observations
GROUP BY species_id
HAVING COUNT(*) < 5;

-- 9. Observadores con más observaciones
SELECT observer, COUNT(*) AS total
FROM observations
GROUP BY observer
ORDER BY total DESC;
-- NIVEL 3
-- 10. Nombre de la región para cada observación
SELECT o.id AS observation_id, r.name AS region_name
FROM observations o
JOIN regions r ON o.region_id = r.id;

-- 11. Nombre científico de cada especie observada
SELECT o.id AS observation_id, s.scientific_name
FROM observations o
JOIN species s ON o.species_id = s.id;

-- 12. Especie más observada por cada región
SELECT r.name AS region_name, s.scientific_name, COUNT(*) AS total
FROM observations o
JOIN regions r ON o.region_id = r.id
JOIN species s ON o.species_id = s.id
GROUP BY r.name, s.scientific_name
HAVING COUNT(*) = (
    SELECT MAX(cnt) 
    FROM (
        SELECT COUNT(*) AS cnt
        FROM observations o2
        WHERE o2.region_id = o.region_id
        GROUP BY o2.species_id
    ) sub
);