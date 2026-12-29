# Module 3: Exploratory Data Analysis & Data Visualization
# Synthetic teaching data derived from Module 2; run in project root.
# Install once before class: install.packages(c("ggplot2", "dplyr", "tidyr"))

# Slide 6: Load packages and import the data
library(ggplot2)
library(dplyr)
library(tidyr)

study <- read.csv(
  "data/stress_survey_clean.csv"
)
dim(study)

# Slide 7: Examine the data again
str(study)
table(study$group)
colSums(is.na(study))

# Slide 8: Descriptive statistics
x <- study$stress_pre
sum(!is.na(x))
mean(x, na.rm = TRUE)
median(x, na.rm = TRUE)
sd(x, na.rm = TRUE)
IQR(x, na.rm = TRUE)

# Slide 9: Prepare data for each graph
pre <- study |>
  filter(!is.na(stress_pre))
sleep <- study |>
  filter(!is.na(sleep_hours),
         !is.na(stress_pre))
paired <- study |>
  filter(!is.na(stress_change))

# Slide 10: The grammar of graphics
theme_set(theme_minimal())
ggplot(sleep, aes(
  x = sleep_hours,
  y = stress_pre
)) + geom_point()

# Slide 11: Histograms
ggplot(pre, aes(stress_pre)) +
  geom_histogram(binwidth = 2,
    boundary = 15, fill = "#007073",
    color = "white") +
  labs(x = "Baseline stress score",
    y = "Count",
    title = "Distribution of baseline stress")

# Slide 13: Bar charts
ggplot(study, aes(group)) +
  geom_bar(fill = "#007073") +
  labs(x = "Group", y = "Participants",
    title = "Participants by group")

# Slide 14: Boxplots and individual observations
ggplot(pre, aes(group, stress_pre)) +
  geom_boxplot(fill = "#DCE8E8",
    outlier.shape = NA) +
  geom_point(position = position_jitter(
    width = .08, height = 0, seed = 4),
    color = "#007073", size = 3) +
  labs(x = "Group", y = "Baseline stress score",
    title = "Baseline stress by group")

# Slide 16: Scatterplots
base_sleep <- ggplot(sleep,
  aes(sleep_hours, stress_pre)) +
  labs(x = "Sleep (hours)",
    y = "Baseline stress score",
    title = "Sleep and baseline stress")
base_sleep +
  geom_point(color = "#007073", size = 3)

# Slide 17: Add a regression line
base_sleep +
  geom_point(color = "#007073", size = 3) +
  geom_smooth(method = "lm", se = FALSE,
    color = "#D17A47")

# Slide 18: Map color and shape to groups
base_sleep +
  aes(color = group, shape = group) +
  geom_point(size = 3) +
  scale_color_manual(values =
    c("#007073", "#D17A47")) +
  labs(title = "Sleep and stress by group",
    color = "Group", shape = "Group")

# Slide 19: Faceting: one plot per group
base_sleep +
  geom_point(color = "#007073", size = 3) +
  facet_wrap(~ group) +
  labs(title = "Sleep and stress by group")

# Slide 20: Prepare repeated measurements
long <- paired |>
  pivot_longer(
    cols = c(stress_pre, stress_post),
    names_to = "time", values_to = "stress") |>
  mutate(time = factor(time,
    levels = c("stress_pre", "stress_post")))
dim(long)

# Slide 21: Visualize change over time
ggplot(long, aes(time, stress,
  group = participant_id)) +
  geom_line(alpha = .55, color = "#007073") +
  geom_point(color = "#007073", size = 2) +
  facet_wrap(~ group) +
  scale_x_discrete(labels = c("Pre", "Post")) +
  labs(x = "Time", y = "Stress score",
    title = "Individual stress trajectories")

# Slide 22: Summarize change by group
group_summary <- paired |>
  group_by(group) |>
  summarise(n = n(),
    mean_change = mean(stress_change),
    sd = sd(stress_change),
    se = sd / sqrt(n),
    .groups = "drop")
group_summary

# Slide 23: Plot group means
change_plot <- ggplot(group_summary,
  aes(group, mean_change)) +
  labs(x = "Group", y = "Mean change (post − pre)")
change_plot +
  geom_col(fill = "#007073", width = .6) +
  geom_hline(yintercept = 0) +
  labs(title = "Mean stress change by group")

# Slide 24: Show uncertainty around a mean
change_plot +
  geom_point(color = "#007073", size = 3) +
  geom_errorbar(aes(ymin = mean_change - se,
    ymax = mean_change + se), width = .15,
    color = "#007073") +
  geom_hline(yintercept = 0, linetype = "dashed") +
  labs(title = "Mean change ± 1 standard error")

# Slide 26: Save and reproduce the visualization
p <- base_sleep + geom_point()
dir.create("output", showWarnings = FALSE)
ggsave("output/sleep_stress.png",
  plot = p, width = 7, height = 5, dpi = 300)
