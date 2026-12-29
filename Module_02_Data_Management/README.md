# Module 2: Data Management, Wrangling, Cleaning & Quality Assessment

Open `Module_02_Data_Management.Rproj` in RStudio to set the working directory. Then open `analysis.R` or `report.qmd`.

MODULE 2 — DEMONSTRATION FILES
Extract the ZIP into a folder. In RStudio create/open a project in that folder.
Requires R 4.1+, dplyr, tidyr, and Quarto for rendering the optional report.
Install packages once: install.packages(c("dplyr", "tidyr"))
Run analysis.R in order. The raw CSV is not overwritten. The script creates output/stress_survey_clean.csv.
Render report.qmd for a reproducible summary. The data are synthetic, not human participant records.

Codebook: participant_id = unique identifier, group = control/treatment, sleep_hours = 0–24 hours, stress_pre/stress_post = 0–40, 99 = missing in stress variables. Blank cells are missing. Exact duplicates are accidental in this example. Unverifiable impossible sleep values are recoded as NA. Change = post − pre. For change summaries exclude only missing pre/post pairs.

