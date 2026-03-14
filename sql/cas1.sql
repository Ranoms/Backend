INSERT INTO t_candidats (nom) VALUES
('Candidat 1'),
('Candidat 2'),
('Candidat 3'),
('Candidat 4');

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

(1,4,2,5), 
(1,2,3,8),  


(2,5,1,2),  
(2,1,2,2); 

INSERT INTO t_notes (candidat_id, matiere_id, correcteur_id, note) VALUES


(1,1,1,15),
(1,1,2,10),
(1,1,3,12),


(1,2,1,10),
(1,2,2,13),


(2,1,1,9),
(2,1,2,8),
(2,1,3,11),


(2,2,1,11),
(2,2,2,11),


(3,1,1,16),
(3,1,2,10),
(3,1,3,12);