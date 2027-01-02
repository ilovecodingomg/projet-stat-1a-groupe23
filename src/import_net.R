########################################
#importation des données après nettoyage
########################################

BUCKET_NAME <- "juuuuuuliette"

# données fr

S3_INPUT_FILE_PATH <- "s3://juuuuuuliette/diffusion/projet_stat/df_fr.rds"

# Importation des données
df_fr <-  aws.s3::s3read_using(
  FUN = readRDS,
  object = S3_INPUT_FILE_PATH,
  bucket = BUCKET_NAME,
  opts = list("region" = "")
)

# données absenteisme

S3_INPUT_FILE_PATH <- "s3://juuuuuuliette/diffusion/projet_stat/df_absen.rds"

# Importation des données
df_absen <-  aws.s3::s3read_using(
  FUN = readRDS,
  object = S3_INPUT_FILE_PATH,
  bucket = BUCKET_NAME,
  opts = list("region" = "")
)

# données bien etre

S3_INPUT_FILE_PATH <- "s3://juuuuuuliette/diffusion/projet_stat/df_bien_etre.rds"

# Importation des données
df_bien_etre <-  aws.s3::s3read_using(
  FUN = readRDS,
  object = S3_INPUT_FILE_PATH,
  bucket = BUCKET_NAME,
  opts = list("region" = "")
)

# données fr

S3_INPUT_FILE_PATH <- "s3://juuuuuuliette/diffusion/projet_stat/df_perf.rds"

# Importation des données
df_perf <-  aws.s3::s3read_using(
  FUN = readRDS,
  object = S3_INPUT_FILE_PATH,
  bucket = BUCKET_NAME,
  opts = list("region" = "")
)




### pour faire propre

rm(BUCKET_NAME, S3_INPUT_FILE_PATH)
