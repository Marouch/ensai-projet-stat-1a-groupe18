# ==============================================================================
# 04_import_fichier_nettoye.R
# Ce script gère l'importation des données nettoyées depuis un bucket S3.
# ==============================================================================

# Configuration de l'accès S3
BUCKET_NAME <- "ludo2ne"
S3_INPUT_FILE_PATH <- "diffusion/ENSAI/Stats/pisa_fr.csv"

# Importation des données
df <- aws.s3::s3read_using(
  FUN = readr::read_csv2,
  object = S3_INPUT_FILE_PATH,
  bucket = BUCKET_NAME,
  locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)
