\name{calculate_rate}
\alias{calculate_rate}
\title{Calculate a public health rate}
\usage{
calculate_rate(cases, population, per = 100000)
}
\arguments{
\item{cases}{A non-negative numeric vector containing event counts.}
\item{population}{A positive numeric vector containing population sizes. Must have the same length as cases, or length one.}
\item{per}{The multiplier used to express the rate. Defaults to 100000.}
}
\value{A numeric vector of rates. Missing values are retained.}
\description{Calculates an event rate using a count, a population, and a rate multiplier.}
\examples{
calculate_rate(c(25, 40), c(10000, 20000))
}
