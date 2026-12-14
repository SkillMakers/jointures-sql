-- Une petite entreprise : 5 services, 6 employés, 3 projets.
-- Voulu : Léo n'a pas encore de service ; Juridique et Achats n'ont encore personne.
CREATE TABLE service (
  id   INT PRIMARY KEY,
  nom  VARCHAR(50) NOT NULL
);

CREATE TABLE employe (
  id          INT PRIMARY KEY,
  nom         VARCHAR(50) NOT NULL,
  salaire     INT NOT NULL,
  id_service  INT,
  id_manager  INT,
  FOREIGN KEY (id_service) REFERENCES service (id),
  FOREIGN KEY (id_manager) REFERENCES employe (id)
);

CREATE TABLE projet (
  id   INT PRIMARY KEY,
  nom  VARCHAR(50) NOT NULL
);

CREATE TABLE affectation (
  id_employe  INT NOT NULL,
  id_projet   INT NOT NULL,
  PRIMARY KEY (id_employe, id_projet),
  FOREIGN KEY (id_employe) REFERENCES employe (id),
  FOREIGN KEY (id_projet) REFERENCES projet (id)
);

INSERT INTO service VALUES
  (1, 'Informatique'), (2, 'Marketing'), (3, 'Comptabilité'), (4, 'Juridique'), (5, 'Achats');

INSERT INTO employe VALUES
  (1, 'Nadia', 4000, 1, NULL),
  (2, 'Karim', 3000, 1, 1),
  (3, 'Julie', 3000, 1, 1),
  (4, 'Marc',  2800, 2, 1),
  (5, 'Sofia', 2900, 3, 1),
  (6, 'Léo',   2000, NULL, 1);

INSERT INTO projet VALUES
  (1, 'Site web'), (2, 'Application mobile'), (3, 'Migration');

INSERT INTO affectation VALUES
  (2, 1), (2, 2), (3, 1), (4, 1);
