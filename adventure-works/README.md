# Ventes Adventure Works

Jeu de données d'exemple Adventure Works · Projet de formation

**Résultats :** 24,9 M$ de chiffre d'affaires, 25 164 commandes, 2,2 % de retours, objectifs du mois suivis.

**Ce que j'ai fait :**
- Power Query : import de 8 tables (ventes depuis un dossier de fichiers, produits, clients, calendrier, retours, territoires), colonnes de date.
- Modèle en étoile : tables de faits Ventes et Retours, tables de recherche.
- DAX : 32 mesures — chiffre d'affaires, coût, bénéfice, cumul depuis le début de l'année, mois précédent, objectif (+10 %), cumuls glissants sur 10 et 90 jours, taux de retour, simulation d'ajustement de prix — voir [`dax/`](dax).
- Power BI : tableau de bord (`Rapport-Adventure-Works.pbix`).
