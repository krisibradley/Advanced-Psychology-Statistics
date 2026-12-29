# Advanced Statistics & Applied Data Analytics in Psychology

**PSYC 3973 | Northeastern University | Spring 2027**  
Kristopher Bradley, Ph.D.

Classroom demonstrations in R and Quarto. These materials support a course in advanced statistical methods and practical data analytics, with an emphasis on reproducible research.

## Demonstration modules

| Module | Topic | Skills |
| --- | --- | --- |
| [01](Module_01_Introduction_to_R/) | Statistical Foundations & Introduction to R and Quarto | R commands, data frames, statistical analyses, reproducible reports |
| [02](Module_02_Data_Management/) | Data Management, Wrangling, Cleaning & Quality Assessment | Missing data, duplicates, transformations, grouped summaries, reshaping |
| [03](Module_03_Data_Visualization/) | Exploratory Data Analysis & Data Visualization | Descriptive summaries, ggplot2, distributions, relationships, repeated measurements |

Additional modules will be added during the semester.

## Before class

1. Install [R](https://cran.r-project.org/) and [RStudio Desktop](https://posit.co/download/rstudio-desktop/) in that order.
2. In the RStudio Console, run `install.packages(c("tidyverse", "rmarkdown"))` once. Use a current stable R release (at least R 4.1).
3. Test Quarto by creating and rendering a new HTML document in RStudio. If Quarto is not available, see [Quarto downloads](https://quarto.org/docs/download/).

## How to use the files

1. On the repository page, select **Code > Download ZIP**, then extract the ZIP. No GitHub account or Git installation is needed to download public files.
2. Open the folder for the current module and double-click its `.Rproj` file (or open the project from RStudio). This sets the working directory to the module folder.
3. Open `analysis.R` and run the commands in order. Use Ctrl+Enter (Windows) or Cmd+Enter (Mac) to execute selected code in the Source pane.
4. Open `report.qmd` and select **Render** to reproduce the example report.
5. Keep each module's `data/` folder next to its script and report so relative file paths continue to work. Do not modify the original data files.

## Data and course materials

All datasets currently included are synthetic teaching examples, not actual human participant records. Module 3 contains its own copy of the cleaned Module 2 data, so it can be used independently. Module-specific README files describe the variables and cleaning rules.

Canvas remains the official location for slides, assessments, deadlines and submissions. Do not upload student work, private research data or assessment solutions to this repository.
