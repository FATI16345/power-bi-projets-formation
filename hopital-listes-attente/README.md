# Listes d'attente hospitalières (Inpatient / Outpatient)

Données Kaggle · Projet de formation

**Question :** combien de patients attendent, depuis combien de temps, et dans quelles spécialités ?

**Résultats :** 708 729 patients en attente en mars 2021, +10,7 % sur un an ; 27 % attendent depuis plus de 18 mois.

**Ce que j'ai fait :**
- Power Query : fusion de plusieurs fichiers (dossiers Inpatient et Outpatient) et d'une table de correspondance des spécialités ; nettoyage des tranches d'attente.
- DAX : liste d'attente du dernier mois, même mois l'année précédente, sélecteur moyenne / médiane — voir [`dax/mesures.dax`](dax/mesures.dax).
- Power BI : tableau de bord (`Rapport-Hopital.pbix`).
