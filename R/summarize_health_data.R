#' Summarize public health counts and population
#'
#' Adds the total number of events, total population, and calculated rate
#' for a data frame. The result is returned as an S3 `health_summary` object.
#'
#' @param data A data frame containing event-count and population columns.
#' @param cases Name of the column containing event counts, supplied as a
#'   character string.
#' @param population Name of the column containing population values, supplied
#'   as a character string.
#' @param per Rate multiplier. Defaults to 100000.
#'
#' @return A one-row data frame with `total_cases`, `total_population`, and
#'   `rate`, and class `health_summary`.
#' @examples
#' health <- data.frame(cases = c(12, 18), population = c(5000, 7000))
#' summarize_health_data(health, cases = "cases", population = "population")
#' @export
summarize_health_data <- function(data, cases, population, per = 100000) {
  if (!is.data.frame(data)) stop("data must be a data frame.", call. = FALSE)
  if (length(cases) != 1L || !is.character(cases) || !cases %in% names(data)) {
    stop("cases must name one existing column in data.", call. = FALSE)
  }
  if (length(population) != 1L || !is.character(population) || !population %in% names(data)) {
    stop("population must name one existing column in data.", call. = FALSE)
  }
  x <- data[[cases]]
  n <- data[[population]]
  if (!is.numeric(x) || !is.numeric(n)) {
    stop("The cases and population columns must be numeric.", call. = FALSE)
  }
  total_cases <- sum(x, na.rm = TRUE)
  total_population <- sum(n, na.rm = TRUE)
  if (anyNA(x) || anyNA(n)) {
    total_cases <- if (all(is.na(x))) NA_real_ else total_cases
    total_population <- if (all(is.na(n))) NA_real_ else total_population
  }
  result <- data.frame(
    total_cases = total_cases,
    total_population = total_population,
    rate = calculate_rate(total_cases, total_population, per = per)
  )
  class(result) <- c("health_summary", "data.frame")
  attr(result, "rate_multiplier") <- per
  result
}
