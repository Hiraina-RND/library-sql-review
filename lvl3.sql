-- Les auteurs qui ont écrit ou co-écrit au moins deux livres, avec leur nombre de livres : 5 lignes.
select a.*, count(e) as nb_livres
from auteur a
join ecrire e on e.id_auteur = a.id_auteur
group by a.id_auteur
having count(e) >= 2;

--  Les cinq livres les plus empruntés, tous exemplaires confondus : 5 lignes, le premier totalise 17 emprunts.
select l.*, count(em) as nb_emprunts
from livre l
join exemplaire ex on ex.id_livre = l.id_livre
join emprunt em on em.id_exemplaire = ex.id_exemplaire
group by l.id_livre
order by nb_emprunts desc
limit 5;

--  Pour chaque adhérent, le nombre d'emprunts rendus après la date prévue, du plus grand au plus petit : 19 lignes.
select a.*, count(em) as nb_emprunts_retard
from adherent a
join emprunt em on em.id_adherent = a.id_adherent
where em.date_retour > em.date_retour_prevue
group by a.id_adherent
order by nb_emprunts_retard desc;

-- Le nombre de filleuls de chaque parrain : 4 lignes.
select p.*, count(f) as nb_filleuls
from adherent p
join adherent f on f.id_parrain = p.id_adherent
group by p.id_adherent;

--  La durée moyenne des emprunts rendus, par catégorie, arrondie à une décimale : 5 lignes.
select c.libelle, round(avg(em.date_retour - em.date_emprunt), 2) as duree_moyenne
from categorie c
join livre l on l.id_categorie = c.id_categorie
join exemplaire ex on ex.id_livre = l.id_livre
join emprunt em on em.id_exemplaire = ex.id_exemplaire
group by c.id_categorie;
