INSERT INTO t_candidats (nom) VALUES
('Candidat 1'),
('Candidat 2');


INSERT INTO t_matieres (nom) VALUES
('JAVA'),
('PHP');

INSERT INTO t_correcteurs (nom) VALUES
('Correcteur 1'),
('Correcteur 2'),
('Correcteur 3');

INSERT INTO t_operateurs (operateur) VALUES
('>'),
('<'),
('='),
('>='),
('<=');
 
INSERT INTO t_resolutions (nom) VALUES
('min'),
('max'),
('moyenne');

INSERT INTO t_param (matiere_id, operateur_id, resolution_id, seuil) VALUES
(1,2,2,7),
(1,4,3,7),
(2,5,1,2),
(2,1,2,2);

 



SELECT * FROM t_candidats;
SELECT * FROM t_matieres;
SELECT * FROM t_correcteurs;
SELECT * FROM t_operateurs;
SELECT * FROM t_resolutions;
SELECT * FROM t_param;
SELECT * FROM t_notes;
SELECT * FROM t_resultats;
