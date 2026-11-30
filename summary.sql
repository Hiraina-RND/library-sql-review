-- Les adhérents qui ont actuellement plus d'un emprunt en cours : 5 lignes.
select a.*, count(em) as nb_emprunts_en_cours
from adherent a
join emprunt em on em.id_adherent = a.id_adherent
where em.date_retour is null
group by a.id_adherent
having count(em) > 1;

-- Pour chaque catégorie : le nombre de livres, le nombre d'exemplaires et le nombre total d'emprunts : 6 lignes ; la catégorie Roman compte 10 livres, 28 exemplaires et 117 emprunts.
select c.libelle, count(distinct l.id_livre) as nb_livres, count(distinct ex.id_exemplaire) as nb_exemplaires, count(em) as nb_emprunts
from categorie c
join livre l on l.id_categorie = c.id_categorie
join exemplaire ex on ex.id_livre = l.id_livre
join emprunt em on em.id_exemplaire = ex.id_exemplaire
group by c.id_categorie;