-- @ 01 INNER JOIN : les correspondances
SELECT e.nom, s.nom AS service
FROM employe e
JOIN service s ON s.id = e.id_service
ORDER BY e.id;

-- @ 02 LEFT JOIN : tous les employés
SELECT e.nom, s.nom AS service
FROM employe e
LEFT JOIN service s ON s.id = e.id_service
ORDER BY e.id;

-- @ 03 RIGHT JOIN : tous les services
SELECT e.nom, s.nom AS service
FROM employe e
RIGHT JOIN service s ON s.id = e.id_service
ORDER BY s.id, e.id;

-- @ 04 Le même résultat en LEFT JOIN, tables inversées
SELECT e.nom, s.nom AS service
FROM service s
LEFT JOIN employe e ON e.id_service = s.id
ORDER BY s.id, e.id;

-- @ 05 FULL JOIN : tout le monde (pas sous MySQL)
SELECT e.nom, s.nom AS service
FROM employe e
FULL JOIN service s ON s.id = e.id_service
ORDER BY e.id, s.id;

-- @ 06 FULL JOIN sous MySQL : LEFT JOIN + les services sans employé
SELECT e.nom, s.nom AS service
FROM employe e
LEFT JOIN service s ON s.id = e.id_service
UNION ALL
SELECT e.nom, s.nom
FROM employe e
RIGHT JOIN service s ON s.id = e.id_service
WHERE e.id IS NULL;

-- @ 07 Exercice 1 : les employés qui ont un service, avec son nom, salaire de 3000 ou plus
SELECT e.nom, s.nom AS service, e.salaire
FROM employe e
JOIN service s ON s.id = e.id_service
WHERE e.salaire >= 3000
ORDER BY e.id;

-- @ 08 Exercice 2 : les employés sans service
SELECT e.nom
FROM employe e
LEFT JOIN service s ON s.id = e.id_service
WHERE s.id IS NULL;

-- @ 09 Choisir 1 : les services sans aucun employé
SELECT s.nom
FROM service s
LEFT JOIN employe e ON e.id_service = s.id
WHERE e.id IS NULL
ORDER BY s.id;

-- @ 10 Choisir 2 : le nombre d'employés par service, y compris zéro
SELECT s.nom, COUNT(e.id) AS nb
FROM service s
LEFT JOIN employe e ON e.id_service = s.id
GROUP BY s.id, s.nom
ORDER BY s.id;

-- @ 11 Choisir 3 : tout ce qui n'a pas de correspondance, des deux côtés (pas sous MySQL)
SELECT e.nom, s.nom AS service
FROM employe e
FULL JOIN service s ON s.id = e.id_service
WHERE e.id IS NULL OR s.id IS NULL
ORDER BY e.id, s.id;

-- @ 12 Trois tables : le JOIN qui annule le LEFT JOIN
SELECT e.nom, p.nom AS projet
FROM employe e
LEFT JOIN affectation a ON a.id_employe = e.id
JOIN projet p ON p.id = a.id_projet
ORDER BY e.id, p.id;

-- @ 13 Trois tables : LEFT JOIN jusqu'au bout
SELECT e.nom, p.nom AS projet
FROM employe e
LEFT JOIN affectation a ON a.id_employe = e.id
LEFT JOIN projet p ON p.id = a.id_projet
ORDER BY e.id, p.id;

-- @ 14 Auto-jointure : chaque employé et son manager
SELECT e.nom, m.nom AS manager
FROM employe e
LEFT JOIN employe m ON m.id = e.id_manager
ORDER BY e.id;

-- @ 15 CROSS JOIN : toutes les combinaisons
SELECT COUNT(*) AS lignes
FROM employe e
CROSS JOIN service s;

-- @ 16 Piège : la masse salariale du service Informatique
SELECT SUM(e.salaire) AS total
FROM employe e
WHERE e.id_service = 1;

-- @ 17 Piège : la même somme, après une jointure avec les projets
SELECT SUM(e.salaire) AS total
FROM employe e
LEFT JOIN affectation a ON a.id_employe = e.id
WHERE e.id_service = 1;

-- @ 18 Piège : les lignes qui sont additionnées
SELECT e.nom, e.salaire, a.id_projet
FROM employe e
LEFT JOIN affectation a ON a.id_employe = e.id
WHERE e.id_service = 1
ORDER BY e.id, a.id_projet;

-- @ 19 Piège : SUM(DISTINCT), la fausse bonne idée
SELECT SUM(DISTINCT e.salaire) AS total
FROM employe e
LEFT JOIN affectation a ON a.id_employe = e.id
WHERE e.id_service = 1;

-- @ 20 Piège : le correctif, compter les projets avant de joindre
SELECT SUM(e.salaire) AS total, SUM(COALESCE(a.nb, 0)) AS affectations
FROM employe e
LEFT JOIN (
  SELECT id_employe, COUNT(*) AS nb
  FROM affectation
  GROUP BY id_employe
) a ON a.id_employe = e.id
WHERE e.id_service = 1;
