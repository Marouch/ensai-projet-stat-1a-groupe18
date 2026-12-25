library(dplyr)

df_net %>%
  distinct()

str(df_net)

df_uniques <- df_net %>%
  select(where(~ n_distinct(.)==1))

names(df_uniques)
summary(df_net)

quartiles <- df_net %>%
  select(where(is.numeric)) %>%
  pivot_longer(everything(), names_to = "variable", 
               values_to ="valeur") %>%
  group_by(variable) %>%
  summarise(
    Min = min(valeur, na.RM = TRUE),
    Q1 = quantile(valeur, 0.25, na.rm = TRUE),
    mediane = median(valeur, na.rm = TRUE),
    Q3 = quantile(valeur, 0.75, na.rm = TRUE),
    Max = max(valeur, na.rm = TRUE)
  )
quartiles