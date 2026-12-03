\name{summarize_health_data}
\alias{summarize_health_data}
\title{Summarize public health counts and population}
\usage{
summarize_health_data(data, cases, population, per = 100000)
}
\arguments{
\item{data}{A data frame containing event-count and population columns.}
\item{cases}{Name of the column containing event counts, as a character string.}
\item{population}{Name of the population column, as a character string.}
\item{per}{Rate multiplier. Defaults to 100000.}
}
\value{A one-row data frame with total_cases, total_population, and rate, and class health_summary.}
\description{Adds totals and a calculated rate for a data frame.}
\examples{
health <- data.frame(cases = c(12, 18), population = c(5000, 7000))
summarize_health_data(health, cases = "cases", population = "population")
}
