# DATA 606 Final Project

## NYCHA Electricity Consumption and Cost

This project analyzes electricity consumption and electricity costs among New York City Housing Authority (NYCHA) developments.

The analysis compares electricity records across the five New York City boroughs:

- Bronx
- Brooklyn
- Manhattan
- Queens
- Staten Island

## Research Question

How is electricity consumption associated with electricity cost among NYCHA housing developments in New York City, and how does this relationship vary across boroughs?

## Dataset

The dataset contains monthly electricity billing records for NYCHA developments.

The main variables include:

- Development name
- Borough
- Revenue month
- Electricity consumption
- Current electricity charges
- KWH charges

Electricity consumption is reported in kilowatt-hours in the original dataset and converted to megawatt-hours (MWh) for visualization.

Electricity costs are reported in U.S. dollars (USD).

## Data Source

The data were obtained from NYC Open Data.

**Dataset:** Electric Consumption and Cost  
**Publisher:** New York City Housing Authority  
**Source:** [NYC Open Data — Electric Consumption and Cost](https://data.cityofnewyork.us/d/jr24-e7cr)

## Methods

The project uses R and Quarto to:

- Import the original CSV file.
- Clean and prepare the variables.
- Convert electricity and cost fields to numeric values.
- Remove invalid or missing records when necessary.
- Calculate summary statistics.
- Compare electricity consumption and cost by borough.
- Create scatter plots and boxplots.
- Display electricity consumption in MWh.
- Display electricity cost in USD.

## Repository Structure

- [`01-Project-Proposal/`](01-Project-Proposal/) — original project proposal.
  - [Quarto source](01-Project-Proposal/DATA606-Final-Project.qmd)
  - [HTML proposal](01-Project-Proposal/DATA606-Final-Project.html)
  - [Proposal PDF](01-Project-Proposal/DATA%20606%20Data%20Project%20Proposal.pdf)
- [`02-Final-Report/`](02-Final-Report/) — final report source and rendered outputs.
  - [Quarto source](02-Final-Report/DATA606-Final-Project.qmd)
  - [HTML report](02-Final-Report/DATA606-Final-Project.html)
  - [PDF report](02-Final-Report/DATA606-Final-Project.pdf)
  - [Report stylesheet](02-Final-Report/report-style.css)
- [`Data/`](Data/) — original dataset, tracked with Git LFS.
  - `Electric_Consumption_And_Cost_(2010_-_Sep_2025)_20261018.csv`

## Published Report

The published proposal is available on RPubs:

[View the DATA 606 NYCHA Electricity Project](https://rpubs.com/howtwo3/data606-nycha-electricity-project)

## How to Run the Project

Clone the repository with Git LFS installed so that the dataset is downloaded correctly. Open the project folder in RStudio, or render from the repository root with:

```bash
quarto render 02-Final-Report/DATA606-Final-Project.qmd
```

The source document reads the dataset from `../Data/Electric_Consumption_And_Cost_(2010_-_Sep_2025)_20261018.csv`, relative to the final-report folder.

The required R packages are:

```r
install.packages(c(
  "readr",
  "dplyr",
  "tidyr",
  "ggplot2",
  "knitr",
  "scales"
))
```

## Study Type

This is an observational study. The researcher did not assign electricity consumption, costs, boroughs, or billing periods.

The results describe the observed NYCHA records and do not establish causation.

## Limitations

The analysis does not include all factors that may affect electricity consumption and cost, such as:

- Building size
- Occupancy
- Weather
- Utility rate changes
- Building efficiency
- Type of equipment
- Billing adjustments

Therefore, the findings cannot be generalized to every building in New York City.

## AI Use

ChatGPT was used to help interpret the assignment requirements, organize the project, improve the English writing, and review the R code.

The data preparation, calculations, tables, visualizations, and conclusions were reviewed by the author.

## Author

Patricio Romero

DATA 606

<!-- FINAL-PROJECT-UPDATE-START -->

---

## Final Project — Fall 2026

**NYCHA Electricity Consumption and Cost**

Patricio Romero | DATA 606 | CUNY School of Professional Studies

### Final Deliverables

| Document | Link |
|---|---|
| Project Proposal | [RPubs](https://rpubs.com/howtwo3/data606-nycha-electricity-project) |
| Updated Final Report | [RPubs](https://rpubs.com/howtwo3/data606-final-Code-2026) |
| Final Presentation | [RPubs](https://rpubs.com/howtwo3/data606-final-presentation-2026) |
| Final Report PDF | [PDF](02-Final-Report/DATA606-Final-Project.pdf) |
| Final Report Source | [Quarto](02-Final-Report/DATA606-Final-Project.qmd) |
| Presentation Source | [Quarto](03-Presentation/DATA606_Presentation.qmd) |

### Instructor Feedback and Implemented Improvements

The final project was revised based on the instructor's
recommendations.

| Instructor Recommendation | Implemented Improvement | Status |
|---|---|---|
| Use the nycOpenData package instead of the local CSV file. | Data acquisition through the NYC Open Data API using the nycOpenData R package. | Completed |
| Account for the population of each borough. | Incorporated 2020 Census population data to calculate average monthly consumption and charges per 100,000 borough residents. | Completed |

### Research Question

How is electricity consumption associated with current
charges, and do predicted charges differ across boroughs
at the same consumption level?

### Variables

- Dependent variable: Current charges (USD).
- Independent variable 1: Electricity consumption (MWh).
- Independent variable 2: Borough.
- Reference category: Bronx.

### Methodology

- NYC Open Data API integration.
- Data cleaning and transformation.
- Exploratory data analysis.
- Descriptive statistics.
- Population-adjusted analysis.
- Multiple linear regression.
- Regression diagnostics.

### Key Results

| Metric | Result |
|---|---:|
| Billing records | 547,893 |
| NYC boroughs | 5 |
| Mean consumption | 30.1 MWh |
| Median consumption | 11.6 MWh |
| Mean charges | $4,312 |
| Median charges | $2,256 |
| Estimated additional charges per MWh | $115.79 |
| R-squared | 79.33% |
| Adjusted R-squared | 0.7933 |

### Estimated Borough Differences

Estimated differences relative to the Bronx,
holding electricity consumption constant.

| Borough | Estimated Difference |
|---|---:|
| Bronx | Reference category |
| Brooklyn | -$301.05 |
| Manhattan | +$27.57 |
| Queens | -$159.11 |
| Staten Island | +$702.21 |

### Conclusions

Electricity consumption is positively associated with
current charges. Predicted charges also differ across
boroughs at the same consumption level.

The findings can support electricity budget planning,
energy management, and further investigation of
billing patterns.

### Limitations

- Observational data do not establish causation.
- Building size, occupancy, weather, and electricity
  rates are not included in the model.
- Repeated billing records may not be independent.
- Regression diagnostics indicate limitations in
  conventional statistical inference.
- Population normalization uses all borough residents,
  not exclusively NYCHA residents.

### Data Sources

- [NYC Open Data](https://data.cityofnewyork.us/d/jr24-e7cr)
- [NYC Population and Census Data](https://www.nyc.gov/site/planning/planning-level/nyc-population/nyc-population.page)

### R Packages

nycOpenData, readr, dplyr, tidyr, ggplot2,
scales, broom, jsonlite, and knitr.

---

<!-- FINAL-PROJECT-UPDATE-END -->
