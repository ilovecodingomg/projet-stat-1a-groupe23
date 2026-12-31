
### obsolète -> voir import_net.R



# ==============================================================================
# import.R
# Ce script gère l'importation des données brutes depuis un bucket S3.
# ==============================================================================

# Configuration de l'accès S3
BUCKET_NAME <- "juuuuuuliette"
S3_INPUT_FILE_PATH <- "s3://juuuuuuliette/projet_stat/stu_qqq.rds"

# Importation des données
df_raw <-  aws.s3::s3read_using(
  FUN = readRDS,
  object = S3_INPUT_FILE_PATH,
  bucket = BUCKET_NAME,
  opts = list("region" = "")
)
