# Jointures SQL : INNER, LEFT, RIGHT, FULL JOIN, exercices corrigés

Code SQL de la vidéo ItSkillsMaker « Jointures SQL : INNER, LEFT, RIGHT, FULL JOIN (exercices corrigés) ».
Vidéo : https://youtu.be/kNJ5RXz8JR8

Une petite entreprise : 5 services, 6 employés, 3 projets. Léo n'a pas encore de service, Juridique et Achats n'ont
encore aucun employé. Toute la différence entre les jointures, c'est ce qu'elles font de ces trois lignes.

| Jointure | Lignes |
|---|---|
| `JOIN` | 5 |
| `LEFT JOIN` | 6 |
| `RIGHT JOIN` | 7 |
| `FULL JOIN` | 8 |
| `CROSS JOIN` | 30 |

| Fichier | Contenu |
|---|---|
| `donnees.sql` | Les tables et les données |
| `requetes.sql` | Les 20 requêtes, dans l'ordre de la vidéo |
| `preuves/` | Les sorties de PostgreSQL 16 et de MySQL 8.4 |

| Requêtes | Partie de la vidéo |
|---|---|
| 01 | INNER JOIN |
| 02 | LEFT JOIN |
| 03, 04 | RIGHT JOIN, et le même résultat en LEFT JOIN |
| 05, 06 | FULL JOIN, et sa version MySQL |
| 07 à 11 | Exercices 1 à 5 |
| 12, 13 | Trois tables (exercice 6) : le JOIN qui annule le LEFT JOIN, puis la correction |
| 14, 15 | Auto-jointure et CROSS JOIN |
| 16 à 20 | Le piège : la somme qui passe de 10 000 à 13 000, et le correctif |

```sh
bash tout.sh    # lance PostgreSQL 16 et MySQL 8.4 jetables dans Docker, exécute les requêtes, écrit preuves/
```

Sous MySQL, les requêtes 05 et 11 échouent : c'est voulu, MySQL n'a pas de `FULL JOIN`. La requête 06 montre comment
faire autrement.

Sans Docker : charge `donnees.sql` dans une base de test, puis lance les requêtes une par une.

Pour continuer : SQL, 10 exercices corrigés (https://youtu.be/XnukvSXzWxY).
