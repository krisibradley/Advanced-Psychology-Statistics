# Module 2: Data Management, Wrangling, Cleaning & Quality Assessment
# Run from project root. Synthetic teaching data.
# Install once if needed: install.packages(c("dplyr", "tidyr"))
library(dplyr)
library(tidyr)

# Slide 7: Import the raw data
raw <- read.csv(
  "data/stress_survey_raw.csv",
  na.strings = c("", "NA")
)
head(raw, 3)

# Slide 8: Inspect the structure
dim(raw)
names(raw)
str(raw)
summary(raw)

# Slide 9: Inspect the group variable
table(raw$group, useNA = "ifany")
dput(unique(raw$group))

# Slide 10: Identify missing values
colSums(is.na(raw))

# Slide 11: Identify duplicate records
raw[duplicated(raw), ]
raw$participant_id[
  duplicated(raw$participant_id)
]

# Slide 12: Remove exact duplicate rows
clean <- distinct(raw)
nrow(raw)
nrow(clean)
anyDuplicated(
  clean$participant_id)

# Slide 13: Standardize categorical labels
clean <- mutate(clean,
  group = tolower(trimws(group))
)
table(clean$group)

# Slide 14: Recode missing-value codes
clean <- mutate(clean,
  stress_pre = na_if(stress_pre, 99),
  stress_post = na_if(stress_post, 99)
)
colSums(is.na(clean))

# Slide 15: Check for impossible values
filter(clean,
  sleep_hours < 0 | sleep_hours > 24
)
filter(clean,
  stress_pre < 0 | stress_pre > 40 |
  stress_post < 0 | stress_post > 40
)

# Slide 16: Handle impossible values
clean <- mutate(clean,
  sleep_hours = if_else(
    sleep_hours < 0 | sleep_hours > 24,
    NA_real_, sleep_hours
  )
)
colSums(is.na(clean))

# Slide 18: The pipe operator
clean |>
  filter(group == "treatment") |>
  select(participant_id, stress_pre)

# Slide 19: Select variables
sleep_data <- clean |>
  select(participant_id,
         sleep_hours, stress_pre)
dim(sleep_data)

# Slide 20: Filter observations
sleep_data <- sleep_data |>
  filter(!is.na(sleep_hours),
         !is.na(stress_pre))
nrow(sleep_data)

# Slide 21: Create a new variable
clean <- clean |>
  mutate(stress_change =
    stress_post - stress_pre)
head(clean$stress_change)

# Slide 22: Arrange observations
clean |>
  arrange(stress_change) |>
  select(participant_id,
         stress_change) |>
  head(3)

# Slide 23: Prepare the analysis dataset
paired <- clean |>
  filter(!is.na(stress_change))
nrow(paired)
table(paired$group)

# Slide 24: Summarize data by group
paired |>
  group_by(group) |>
  summarise(n = n(),
    mean_change =
      mean(stress_change),
    .groups = "drop")

# Slide 26: Reshape data with pivot_longer()
long <- clean |>
  select(participant_id, group,
         stress_pre, stress_post) |>
  pivot_longer(
    cols = c(stress_pre, stress_post),
    names_to = "time",
    values_to = "stress")
dim(long)

# Slide 27: Verify the cleaned data
with(clean, stopifnot(
  anyDuplicated(participant_id) == 0,
  all(group %in% c("control", "treatment")),
  all(between(sleep_hours, 0, 24), na.rm=TRUE),
  all(between(stress_pre, 0, 40), na.rm=TRUE),
  all(between(stress_post, 0, 40), na.rm=TRUE)
))
colSums(is.na(clean))

# Slide 28: Document and export the data
dir.create("output",
           showWarnings = FALSE)
write.csv(clean,
  "output/stress_survey_clean.csv",
  row.names = FALSE)

