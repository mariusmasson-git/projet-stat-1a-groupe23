library(dplyr)
library(lubridate)
loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage);

library(stringr);

loto <- loto |> 
  mutate(jour_de_tirage = stringr::str_trim(jour_de_tirage));

loto <- loto |>
  select(-c(30:42, 4, 48:50));

loto <- loto |>
  select(-c(29:33));
