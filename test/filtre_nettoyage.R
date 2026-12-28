#comprendre la base de données
df_net %>%
  distinct()
str(df_net)
summary(df_net)

#colonnes avec une unique valeur
df_uniques <- df_net %>%
  select(where(~ n_distinct(.)==1))

#chercher si des doublons dans les observations (auncune)
df_doublons <- df_net %>%
  count(across(everything())) %>%
  filter(n > 1)

#quartiles et valeurs extrêmes
quartiles <- df_net %>%
  select(where(is.numeric)) %>%
  pivot_longer(everything(), names_to = "variable", 
               values_to ="valeur") %>%
  group_by(variable) %>%
  summarise(
    Min = min(valeur, na.rm = TRUE),
    Q1 = quantile(valeur, 0.25, na.rm = TRUE),
    mediane = median(valeur, na.rm = TRUE),
    Q3 = quantile(valeur, 0.75, na.rm = TRUE),
    Max = max(valeur, na.rm = TRUE)
  )

#pourcentage de valeurs manquantes par colonne
table_NA <- df_net %>%
  summarise(across(
    everything(),
    list(
      Nb_NA = ~ sum(is.na(.)),
      Pourcentage_NA = ~ mean(is.na(.)) * 100
    )
  )) %>%
  pivot_longer(
    everything(),
    names_to = c("Variable", ".value"),
    names_pattern = "(.*)_(Nb_NA|Pourcentage_NA)"
  )
table_NA <- table_NA %>%
  arrange(desc(Pourcentage_NA))
table_NA