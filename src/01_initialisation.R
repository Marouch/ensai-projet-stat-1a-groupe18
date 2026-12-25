# ==============================================================================
# 01_initialisation.R
# Ce script configure l'environnement de travail.
# ==============================================================================

# Chargement des packages
library(aws.s3)      # Client S3
library(dplyr)       # Manipulation de dataframes
library(ggplot2)     # Création de graphiques
library(lubridate)   # Gestion des dates et heures
library(readr)       # Lecture/écriture de fichiers texte
library(rmarkdown)   # Génération de rapports
library(stringr)     # Manipulation de chaînes de caractères
library(tidyr)       # Nettoyage et pivotage des données
library(janitor)