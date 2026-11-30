--  Les livres de la catégorie Informatique (id_categorie = 3) parus après 2000, du plus ancien au plus récent : 7 lignes.
select * from livre l
where l.id_categorie = 3 and l.annee_parution > 2000
order by l.annee_parution asc;

-- Les adhérents dont l'adresse e-mail commence par la lettre m, quelle que soit la casse : 2 lignes.
select * from adherent a
where a.email ilike 'm%';

-- Les emprunts effectués en octobre 2026, triés par date : 15 lignes.
select * from emprunt e
where e.date_emprunt >= '2026-10-01' and e.date_emprunt < '2026-11-01'
order by e.date_emprunt asc;
