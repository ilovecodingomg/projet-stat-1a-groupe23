### ANALYSE MONOVARIEES

## absenteisme 


#faire une base clean 

lookup <- c(missed_3_months_1 = 2,
            missed_3_months_2 = 3, 
            missed_3_months_3 = 4, 
            bored = 5, 
            suspended = 6, 
            transport = 7, 
            care_family = 8, 
            sick = 9,
            not_safe = 10,
            could_not_pay = 11,
            nat_disaster = 12, 
            skipped_day = 13, 
            skipped_class = 14, 
            was_late = 15)

df_absen_clean <-rename(df_absen,all_of(lookup))

#passer en facteur

df_absen_clean[,2:17] <- lapply(df_absen[,2:17], factor)

#résumés effectifs

summary(df_absen_clean)

###Analyse

table_raison <- df_absen_clean %>%
  filter(MISSSC == 1) %>%
  mutate(raison = case_when(bored==1 ~ 'ennui', 
                            suspended == 1 ~ 'exclusion', 
                            transport == 1  ~ 'transport', 
                            care_family == 1 ~ 'soin famille', 
                            sick == 1 ~ 'malade', 
                            not_safe == 1 ~ 'insécurité', 
                            could_not_pay == 1 ~ 'frais administratif',
                            nat_disaster == 1 ~ 'catastrophe naturelle'
  )) %>%
  select(raison)

table_raison[is.na(table_raison)] <- 'pas de raison'
table_raison <- table(table_raison)


#ordonnées
table_raison <- table_raison[order(table_raison)]

table_prop_raison <- round(table_raison*100/sum(table_raison), digits=1)


#graphique

bp <- barplot(table_prop_raison, main="raison de l'absentéisme", 
              xlab='raisons données par les élèves', ylab='proportion sur les absents', 
              col="blue",  ylim = c(0, max(table_prop) * 1.15))

text(x = bp, y = table_prop_raison, labels = table_prop_raison,
    pos = 3, font = 2, col = "#1d4e7a")

## bien etre 


# variable BELONG : >0 : sentiment d'appartenance plus élevé que la moyenne des eleves de l'ocde

# variable BULLIED : >0 : plus exposé à l'harcelement que la moyenne des eleves de l'ocde

# variable FEELSAFE : >0 : se sent plus en sécurité que la moyenne des eleves de l'ocde

df_be_absen <- cbind(df_absen, df_bien_etre, by="CNTSTUID") |>
  select(MISSSC, BELONG, BULLIED, FEELSAFE)


df_be_absen <- df_be_absen |> 
  mutate(BULLIED = case_when( BULLIED > 0 ~ 1, 
                              BULLIED <= 0 ~ 0), 
         BELONG = case_when(BELONG >0 ~ 1, 
                            BELONG <=0 ~ 0),
         FEELSAFE = case_when(FEELSAFE >=0 ~ 1, 
                              FEELSAFE <0 ~ 0)
         
  )


table_bien_etre <- df_be_absen |>
  select(1,2) |>
  table()

table_prop_bien_etre <-prop.table(table_bien_etre)*100
