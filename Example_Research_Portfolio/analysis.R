raw <- readLines("XXH2025_YRBS_Data.dat")
length(raw)
head(raw, 2)
nchar(raw[1])
study <- data.frame(
  age = as.numeric(substr(raw, 17, 17)),
  sex = as.numeric(substr(raw, 18, 18)),
  grade = as.numeric(substr(raw, 19, 19)),
  activity = as.numeric(substr(raw, 104, 104)),
  mental_health = as.numeric(substr(raw, 112, 112)),
  strength = as.numeric(substr(raw, 126, 126)),
  weight = as.numeric(substr(raw, 389, 398)),
  stratum = as.numeric(substr(raw, 399, 401)),
  psu = as.numeric(substr(raw, 402, 407))
)
View(study)
dim(study)
str(study)
summary(study)
study$activity_days <- study$activity - 1
study$strength_days <- study$strength - 1
colSums(is.na(study))
write.csv(study, "YRBS_2025_clean.csv",
          row.names = FALSE)
study$active_7 <- as.integer(study$activity_days == 7)
study$strength_3plus <- as.integer(study$strength_days >= 3)
study$poor_mental_health <- as.integer(study$mental_health >= 4)
table(study$active_7, useNA = "ifany")
table(study$strength_3plus, useNA = "ifany")
table(study$poor_mental_health, useNA = "ifany")
table(study$strength_3plus, study$poor_mental_health)
prop.table(
  table(study$strength_3plus, study$poor_mental_health),
  margin = 1
) * 100
install.packages("survey")
library(survey)

design <- svydesign(
  ids = ~psu,
  strata = ~stratum,
  weights = ~weight,
  data = study,
  nest = TRUE
)
svychisq(
  ~strength_3plus + poor_mental_health,
  design = design,
  statistic = "F"
)
svyby(
  ~poor_mental_health,
  ~strength_3plus,
  design,
  svymean,
  na.rm = TRUE
)
table(study$active_7, study$poor_mental_health)
prop.table(
  table(study$active_7, study$poor_mental_health),
  margin = 1
) * 100
svychisq(
  ~active_7 + poor_mental_health,
  design = design,
  statistic = "F"
)
svyby(
  ~poor_mental_health,
  ~active_7,
  design,
  svymean,
  na.rm = TRUE
)
svyby(
  ~activity_days,
  ~poor_mental_health,
  design,
  svymean,
  na.rm = TRUE
)
svyttest(
  activity_days ~ poor_mental_health,
  design = design
)
strength_summary <- svyby(
  ~poor_mental_health,
  ~strength_3plus,
  design,
  svymean,
  na.rm = TRUE,
  vartype = "ci"
)

View(strength_summary)
library(ggplot2)

ggplot(strength_summary,
       aes(x = factor(strength_3plus),
           y = poor_mental_health)) +
  geom_col(fill = "#007073", width = 0.6) +
  geom_errorbar(
    aes(ymin = ci_l, ymax = ci_u),
    width = 0.15
  ) +
  scale_x_discrete(
    labels = c("0–2 days", "3–7 days")
  ) +
  scale_y_continuous(
    labels = scales::label_percent()
  ) +
  labs(
    title = "Muscle-Strengthening Exercise and Mental Health",
    x = "Days of Muscle-Strengthening Exercise per Week",
    y = "Prevalence of Frequent Poor Mental Health"
  ) +
  theme_minimal()
ggsave(
  "strength_mental_health.png",
  width = 8,
  height = 5,
  dpi = 300
)
# H1: General physical activity and mental health
svychisq(
  ~active_7 + poor_mental_health,
  design = design,
  statistic = "F"
)

# H2: Physical activity days by mental health status
svyttest(
  activity_days ~ poor_mental_health,
  design = design
)

# H3: Muscle-strengthening exercise and mental health
svychisq(
  ~strength_3plus + poor_mental_health,
  design = design,
  statistic = "F"
)
strength_days_summary <- svyby(
  ~poor_mental_health,
  ~strength_days,
  design,
  svymean,
  na.rm = TRUE,
  vartype = "ci"
)

View(strength_days_summary)
ggplot(strength_days_summary,
       aes(x = strength_days,
           y = poor_mental_health)) +
  geom_line(color = "#007073") +
  geom_point(color = "#007073", size = 3) +
  geom_errorbar(
    aes(ymin = ci_l, ymax = ci_u),
    width = 0.15
  ) +
  scale_x_continuous(breaks = 0:7) +
  scale_y_continuous(
    labels = scales::label_percent(),
    limits = c(0, NA)
  ) +
  labs(
    title = "Muscle-Strengthening Frequency and Mental Health",
    x = "Days of Muscle-Strengthening Exercise per Week",
    y = "Prevalence of Frequent Poor Mental Health"
  ) +
  theme_minimal()
strength_model <- svyglm(
  poor_mental_health ~ strength_3plus,
  design = design,
  family = quasipoisson(link = "log")
)

exp(coef(strength_model))
exp(confint(strength_model))