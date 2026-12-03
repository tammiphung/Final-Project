\name{compare_health_rates}
\alias{compare_health_rates}
\title{Compare public health rates across groups}
\usage{
compare_health_rates(data, group, cases, population, per = 100000)
}
\arguments{
\item{data}{A data frame containing group, event-count, and population columns.}
\item{group}{Name of the grouping column, as a character string.}
\item{cases}{Name of the event-count column, as a character string.}
\item{population}{Name of the population column, as a character string.}
\item{per}{Rate multiplier. Defaults to 100000.}
}
\value{A data frame with one row per group and columns group, total_cases, total_population, and rate.}
\description{Aggregates counts and population within each group and calculates a rate.}
\examples{
health <- data.frame(region = c("North", "North", "South"), cases = c(10, 15, 20), population = c(4000, 6000, 8000))
compare_health_rates(health, "region", "cases", "population")
}
