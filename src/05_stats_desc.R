# ==============================================================================
# 04_stats_desc.R
# Ce script génère les statistiques descriptives du jeu de données.
# ==============================================================================

summary(df$AGE)

mean(df$AGE)

ggplot(df, aes(x = AGE)) +
  geom_histogram(bins = 10, fill = "steelblue", color = "white") +
  theme_minimal() +
  labs(
    title = "Distribution de l'âge",
    x = "Âge",
    y = "Effectif"
  )

