# Module 3: Exploratory Data Analysis & Data Visualization

Open `Module_03_Data_Visualization.Rproj` in RStudio to set the working directory. Then open `analysis.R` or `report.qmd`.

MODULE 3 — DEMONSTRATION FILES

1. Extract the ZIP into a new folder. Create/open an RStudio project in that folder.
2. If needed, install packages once in the R console:
   install.packages(c("ggplot2", "dplyr", "tidyr"))
3. Open analysis.R and run selected sections in slide order. R 4.1+ required.
4. Open report.qmd and click Render (requires Quarto).
5. The last code section saves a plot under output/.

The supplied CSV is the cleaned synthetic Module 2 dataset, with exactly 11 participants. NA denotes missing data. Stress scores range from 0–40; stress_change = stress_post - stress_pre. Sleep is in hours. Group is control or treatment. The graphs in the slides were prepared with plotnine using the same data; ggplot2 may produce slightly different formatting and jitter. No clinical conclusions should be drawn.

