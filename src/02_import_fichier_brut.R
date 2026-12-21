# ==============================================================================
# 02_import_fichier_brut.R
# Ce script gère l'importation des données brutes depuis un bucket S3.
# ==============================================================================

library(aws.s3)

# Configuration de l'accès S3
BUCKET_NAME <- "id3210"
S3_INPUT_FILE_PATH <- "diffusion/projet/input/stu_qqq.rds"

# Importation des données
df_raw <-  aws.s3::s3read_using(
  FUN = readRDS,
  object = S3_INPUT_FILE_PATH,
  bucket = BUCKET_NAME,
  opts = list("region" = "")
)
