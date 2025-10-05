exercice 1 :
SELECT v.ville_nom
FROM villes v
ORDER BY v.ville_population_2012 DESC
LIMIT 10

exercice 2 :
SELECT v.ville_nom
FROM villes v
ORDER BY v.ville_surface
LIMIT 50

exercice 3 :
SELECT d.departement_nom
FROM departement d
WHERE d.departement_code LIKE '97%'

exercice 4 :
SELECT v.ville_nom, d.departement_nom
FROM villes v
INNER JOIN departement d ON v.ville_departement = d.departement_id
ORDER BY v.ville_population_2012 DESC
LIMIT 10

exercice 5 :
SELECT d.departement_nom, d.departement_code, COUNT(v.ville_id) AS nbCommune
FROM departement d
INNER JOIN villes v ON d.departement_code = v.ville_departement
GROUP BY d.departement_nom, d.departement_code
ORDER BY nbCommune DESC

exercice 6 :
SELECT d.departement_nom, SUM(v.ville_surface) AS surface_departement
FROM departement d
INNER JOIN villes v ON d.departement_code = v.ville_departement
GROUP BY d.departement_nom
ORDER BY surface_departement DESC
LIMIT 10

exercice 7 : 
SELECT COUNT(v.ville_id) AS nbSaint
FROM villes v
WHERE v.ville_nom LIKE 'Saint%'

exercice 8 :
SELECT v.ville_nom, COUNT(v.ville_nom)
FROM villes v
INNER JOIN departement d ON v.ville_departement = d.departement_code
GROUP BY v.ville_nom
HAVING COUNT(v.ville_nom) > 1
ORDER BY COUNT(v.ville_nom) DESC

exercice 9 : (Pas sûr de correction, car fallait faire en une seule requêtte, car faire une requêtte imbriqué pour moi = 2 requêtte)
SELECT v.ville_nom, v.ville_surface, SUM(v.ville_surface)
FROM villes v
GROUP BY v.ville_nom, v.ville_surface
HAVING SUM(v.ville_surface) > AVG(v.ville_surface)

exercice 10 :
SELECT d.departement_nom, SUM(v.ville_population_2012) AS popuDep
FROM departement d
INNER JOIN villes v ON d.departement_code = v.ville_departement
GROUP BY d.departement_nom
HAVING popuDep >= 2000000

exercice 11: (A pas marché)
UPDATE villes v
SET v.ville_nom = REPLACE(v.ville_nom, '-', ' ') 
WHERE v.ville_nom LIKE 'SAINT-%'