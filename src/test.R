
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
  mutate(raison = case_when(bored==1 ~ 'bored', 
                            suspended == 1 ~ 'suspended', 
                            transport == 1  ~ 'transport', 
                            care_family == 1 ~ 'care_family', 
                            sick == 1 ~ 'sick', 
                            not_safe == 1 ~ 'not_safe', 
                            could_not_pay == 1 ~ 'could_not_pay',
                            nat_disaster == 1 ~ 'nat_disaster'
                            )) %>%
  select(raison)

table_raison[is.na(table_raison)] <- 'no_reason'
table_raison <- table(table_raison)

table_prop <- table_raison/sum(table_raison)

barplot(table_prop)
