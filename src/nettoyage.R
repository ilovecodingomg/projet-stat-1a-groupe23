# ==============================================================================
# nettoyage.R
# Ce script transforme les données brutes en données exploitables.
# ==============================================================================

### Nettoyage des données

#Base de données pour la france

df_fr <- df_raw |>
  filter(CNT == "FRA") |> 
  select(where(~ !all(is.na(.x))))  


#Base de données sur l'absenteisme



#nom des variables liées à l'absentéisme :  starts_with("ST260"), starts_with("ST261"), starts_with("ST062"), MISSSC, SKIPPING


df_absen <- df_fr |> 
  select(CNTSTUID, starts_with("ST260"), starts_with("ST261"), starts_with("ST062"), MISSSC, SKIPPING)


#Base de données sur le bien être 

#nom des variables liées au bien être starts_with("ST267"), starts_with("ST034"), starts_with("ST038"), starts_with("ST265"), starts_with("ST266"), ST315Q01JA, ST315Q09JA, WB150Q01HA, starts_with(WB153), starts_with(WB154), WB155Q01HA, WB155Q02HA, WB155Q04HA, WB155Q06HA, WB155Q08HA, WB155Q09HA, WB155Q10HA, WB156Q01HA, starts_with(WB161), starts_with(WB162), starts_with(WB163), BELONG, BULLIED, FEELSAFE

#certaines variables n'existe pas pour le questionnaire de la france

df_bien_etre <- df_fr |>
  select(CNTSTUID, starts_with("ST267"), starts_with("ST034"), starts_with("ST038"), starts_with("ST265"), starts_with("ST266"), ST315Q01JA, ST315Q09JA, starts_with("WB153"), starts_with("WB154"), WB156Q01HA, starts_with("WB161"), starts_with("WB162"), starts_with("WB163"), BELONG, BULLIED, FEELSAFE)


# Exportation des données nettoyées vers S3
BUCKET_NAME <- "juuuuuuliette"
S3_INPUT_FILE_PATH <- "s3://juuuuuuliette/projet_stat/stu_qqq.rds"

aws.s3::s3write_using(
  df_fr,
  FUN = readr::write_csv2,
  object = FILE_KEY_OUT_S3,
  bucket = MY_BUCKET,
  opts = list("region" = "")
)



