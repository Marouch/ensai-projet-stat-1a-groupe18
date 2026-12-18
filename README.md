# ensai-1a-projet-stat-template

Modèle de dépôt git pour le projet statistique de première année (ENSAI).


## Outils nécessaires

- **R** (version 4.6 )
- **RStudio** (ou Positron)
- **Packages renv** : gestion d'environnement
- **Quarto** : pour la génération de vos rapports reproductibles


## Structure du projet

- `doc/` : rapport de projet généré avec Quarto
- `presentation/` : slides générées avec Quarto
- `src/` : scripts R de traitement
- `suivi/` : pour gérer votre liste de tâches
- `renv.lock` : pour figer les versions des packages


## Lancement rapide

- `renv::restore()` : télécharger et installer toutes les librairies du *renv.lock*
- `src/01_initialisation.R` : activer les librairies et configurer le projet
- `src/02_import_fichier_brut.R` : importer les données
- `src/03_nettoyage.R` : nettoyer les données
  - Si vous souhaitez exporter le fichier nettoyé, renseignez votre bucket et un nom de fichier

### Générer le rapport

- `quarto render doc/rapport.qmd`

Le fichier *model.typ* contient du code natif *typst* pour générer la page de garde et la table des matières. Il n'est à priori pas nécessaire de le modifier.

Le fichier *refs.bib* permet de lister les éléments de la bibliographie.

### Générer la présentation

- `quarto render presentation/slide.qmd`

## Contribuer au projet

### Ajouter un nouveau package

Si vous avez besoin d'une librairie supplémentaire :

1. Ajoutez `library(nom_du_package)` dans `src/01_initialisation.R`.
2. Dans la console, lancez : `renv::snapshot()` (choisissez l'option pour installer le package).
3. Relancez `source("src/01_initialisation.R")`.



