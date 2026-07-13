# CO₂ Emissions per Capita Analysis in Algeria

A course project focused on the analysis and forecasting of CO₂ emissions per capita in Algeria between 1960 and 2014.

The project includes exploratory data analysis, data preprocessing, the development of two forecasting models, model diagnostics, and a comparison of their predictive performance. Linear regression and an ARIMA time-series model were used.

## Project Objective

The main objective of the project was to investigate changes in CO₂ emissions per capita in Algeria and determine which of the selected models provides more accurate forecasts.

The project included:

- data exploration and preparation,
- missing value analysis,
- exploratory data analysis,
- emission trend analysis,
- outlier detection,
- correlation analysis between year and emissions,
- linear regression modelling,
- ARIMA modelling,
- residual diagnostics,
- prediction error evaluation,
- model comparison.

## Data Source

The data comes from the **World Development Indicators** database provided by the World Bank.

The analysed indicator is:

**CO₂ emissions (metric tons per capita)**

The dataset used in the project is located at:

```text
data/API_EN.ATM.CO2E.PC_DS2_en_csv_v2_9908938.csv
```

The original dataset contains information for multiple countries. For this project, only observations related to Algeria were selected.

The dataset covered the period from 1960 to 2017. However, the values for 2015–2017 were missing, so the analysis was based on the complete period from 1960 to 2014.

## Project Methodology

The project was developed according to the main stages of the CRISP-DM methodology:

1. Business understanding,
2. Data understanding,
3. Data preparation,
4. Modelling,
5. Evaluation,
6. Presentation of results and conclusions.

## Exploratory Data Analysis

The exploratory data analysis included:

- dataset structure analysis,
- descriptive statistics,
- missing value analysis,
- emission histogram,
- box plot,
- density plot,
- emission trend over time,
- correlation analysis between year and emissions,
- outlier detection using the 1.5 × IQR method.

The analysis showed that CO₂ emissions per capita in Algeria followed a general upward trend.

The Pearson correlation coefficient between year and emissions was approximately:

```text
r = 0.83
```

This indicates a strong positive relationship between the passage of time and the level of CO₂ emissions.

No outliers were detected in the analysed dataset.

## Data Preparation

The observations related to Algeria were selected from the original dataset. The columns representing individual years were then transformed into a table containing two variables:

- year,
- CO₂ emissions per capita.

The data was divided chronologically into:

- training set: 1960–2010,
- test set: 2011–2014.

A chronological split was used because the observations form a time series.

## Models

### Linear Regression

The first model used in the project was simple linear regression, where:

- CO₂ emissions per capita were the dependent variable,
- year was the explanatory variable.

The linear regression model captured the general upward trend, but it did not fully represent the short-term changes observed in the time series.

The coefficient of determination was:

```text
R² = 0.674
```

This means that the model explained approximately 67% of the variability in CO₂ emissions.

### ARIMA

The second model was an ARIMA time-series model.

The model was selected automatically using:

```r
auto.arima()
```

The selected model was:

```text
ARIMA(1,1,0)
```

The ARIMA model represented the time-series structure more accurately and achieved lower prediction errors on the test set.

Residual diagnostics and the Ljung–Box test did not indicate significant residual autocorrelation.

## Model Comparison

The following metrics were used to evaluate the models:

- MAPE,
- RMSE,
- MAE,
- AIC,
- BIC.

### Test Set Results

| Model | MAPE | RMSE | MAE |
|---|---:|---:|---:|
| Linear regression | 13.37% | 0.4711 | 0.4625 |
| ARIMA | 5.19% | 0.2243 | 0.1864 |

The ARIMA model achieved lower prediction errors than the linear regression model.

Based on the obtained results, ARIMA was selected as the better forecasting model for the analysed time series.

## Conclusions

The analysis showed that CO₂ emissions per capita in Algeria increased over the analysed period, although the growth was not uniform.

Linear regression successfully represented the overall direction of change but did not capture the short-term fluctuations in the data.

The ARIMA model represented the time dependencies more effectively and achieved lower prediction errors on the test set.

For the analysed dataset, the ARIMA(1,1,0) model was selected as the better forecasting model.

## Technologies

- R
- Jupyter Notebook
- R Kernel
- `forecast`
- `MLmetrics`
- built-in statistical and visualisation functions available in R

## Repository Structure

```text
algeria-co2-analysis/
├── analysis.ipynb
├── analysis.R
├── report.pdf
├── data/
│   └── API_EN.ATM.CO2E.PC_DS2_en_csv_v2_9908938.csv
└── README.md
```

## Running the Project

The following tools are required:

- R,
- Jupyter Notebook with an R kernel,
- the `forecast` package,
- the `MLmetrics` package.

The required packages can be installed using:

```r
install.packages("forecast")
install.packages("MLmetrics")
```

Open the following notebook:

```text
Analiza emisji CO₂ per capita w Algierii.ipynb
```

The dataset should be located inside the `data` directory.

The data path in the notebook should be:

```r
file_path <- "data/API_EN.ATM.CO2E.PC_DS2_en_csv_v2_9908938.csv"
```

## Project Files

- `analysis.ipynb` – Jupyter Notebook containing the full analysis, charts, and results,
- `analysis.R` – complete R script used for data preparation, modelling, and evaluation,
- `report.pdf` – final project report,
- `data/API_EN.ATM.CO2E.PC_DS2_en_csv_v2_9908938.csv` – dataset used in the project.

## Author

This project was completed as a course assignment related to data analysis and time-series modelling.
