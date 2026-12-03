# Friedman

## Simple Tools for Public Health Data Analysis

Friedman is a beginner-friendly R package for working with basic public health counts and population data. It helps users calculate rates, summarize overall results, and compare rates across groups. The package uses base R and does not require additional packages.

## Installation

Install the development version from GitHub after the repository is published:

```r
install.packages("devtools")
devtools::install_github("YOUR_GITHUB_USERNAME/Friedman")
library(Friedman)
```

Replace `YOUR_GITHUB_USERNAME` with your GitHub username.

## Functions

- `calculate_rate()` calculates an event rate from counts and population.
- `summarize_health_data()` calculates total cases, total population, and an overall rate. It returns a `health_summary` S3 object.
- `compare_health_rates()` calculates rates for each category in a grouping column.
- `print.health_summary()` provides a readable print method for summary objects.

## Worked example

```r
library(Friedman)

health <- data.frame(
  region = c("North", "North", "South"),
  cases = c(10, 15, 20),
  population = c(4000, 6000, 8000)
)

calculate_rate(25, 10000)
# 250

summarize_health_data(health, cases = "cases", population = "population")
# Public Health Data Summary
#   total_cases total_population rate
# 1          45            18000  250

compare_health_rates(health, "region", "cases", "population")
#   group total_cases total_population rate
# 1 North          25            10000  250
# 2 South          20             8000  250
```

## S3 class and method

`summarize_health_data()` returns an object with class `health_summary`. The package defines `print.health_summary()` so that the summary has a descriptive heading when printed. This demonstrates an S3 class and its corresponding method.

## Intended audience and benefit

The package is intended for students and beginners working with introductory public health data. It brings common rate calculations and group comparisons into a small set of consistent functions, reducing the need to rewrite the same calculations for each dataset. It is a learning-focused set of helpers rather than a replacement for comprehensive epidemiology or statistical packages.

## License

This package is released under CC0. See `LICENSE` for details.

## AI use statement

AI assistance (ChatGPT) was used to help plan the package structure and draft initial function code and documentation. The package author should review, run, understand, test, and revise all code and written content before submission, and should accurately describe any additional tools or assistance used.
