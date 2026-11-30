--  Pour chaque exemplaire en mauvais état : son code-barres, le titre du livre et sa catégorie : 9 lignes.
select ex.code_barre, l.titre, c.libelle as categorie
from exemplaire ex
join livre l on ex.id_livre = l.id_livre
join categorie c on l.id_categorie = c.id_categorie
where ex.etat = 'mauvais';

-- Les livres d'Albert Camus avec leur catégorie : 3 lignes.
select l.*, c.libelle as categorie
from livre l
join categorie c on l.id_categorie = c.id_categorie
join ecrire e on e.id_livre = l.id_livre
join auteur a on a.id_auteur = e.id_auteur
where a.nom = 'Camus' and a.prenom = 'Albert';

-- L'historique des emprunts de Lova Rasoanaivo (date d'emprunt, titre, date de retour), du plus récent au plus ancien : 21 lignes, dont une sans date de retour.
select em.date_emprunt, l.titre, em.date_retour
from emprunt em
join adherent a on em.id_adherent = a.id_adherent
join exemplaire ex on ex.id_exemplaire = em.id_exemplaire
join livre l on l.id_livre = ex.id_livre
where a.nom = 'Rasoanaivo' and a.prenom = 'Lova'
order by em.date_emprunt desc;


-- Les filleuls d'Andrianina Rakotomalala : 3 lignes
select * from adherent a
where a.id_parrain = (select id_adherent from adherent where nom = 'Rakotomalala' and prenom = 'Andrianina');


-- Les livres qui n'ont jamais été empruntés, par aucun de leurs exemplaires : 1 ligne.
select l.* from livre l
left join exemplaire ex on l.id_livre = ex.id_livre
left join emprunt em on ex.id_exemplaire = em.id_exemplaire
where em.id_emprunt is null;
