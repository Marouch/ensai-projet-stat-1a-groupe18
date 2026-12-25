# ==============================================================================
# 03_nettoyage.R
# Ce script transforme les données brutes en données exploitables.
# ==============================================================================

# Nettoyage des données
df_net <- df_raw |>
  filter(CNT == "FRA") |> 
  select(where(~ !all(is.na(.x))))

#standardisation des noms des données
df_net <- clean_names(df_net)

#Retirer les variables st251d08ja et st251d09ja
df_net <- df_net %>% 
  select(-c(st251d08ja, st251d09ja))




# Exportation des données nettoyées vers S3
MY_BUCKET <- "<votre_bucket>"
FILE_KEY_OUT_S3 <- "<dossier>/<nom_fichier>.csv"

aws.s3::s3write_using(
  df,
  FUN = readr::write_csv2,
  object = FILE_KEY_OUT_S3,
  bucket = MY_BUCKET,
  opts = list("region" = "")
)

