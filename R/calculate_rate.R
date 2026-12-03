#' Calculate a public health rate
#'
#' Calculates an event rate using a count, a population, and a rate multiplier.
#'
#' @param cases A non-negative numeric vector containing event counts.
#' @param population A positive numeric vector containing population sizes.
#'   Must be the same length as `cases`, or have length one.
#' @param per The multiplier used to express the rate, such as 1000 or 100000.
#'   Defaults to 100000.
#'
#' @return A numeric vector of rates. Missing values are retained.
#' @examples
#' calculate_rate(c(25, 40), c(10000, 20000))
#' @export
calculate_rate <- function(cases, population, per = 100000) {
  if (!is.numeric(cases) || !is.numeric(population) || !is.numeric(per)) {
    stop("cases, population, and per must be numeric.", call. = FALSE)
  }
  if (length(cases) == 0L || length(population) == 0L) {
    stop("cases and population must not be empty.", call. = FALSE)
  }
  if (!(length(population) %in% c(1L, length(cases)))) {
    stop("population must have length one or the same length as cases.", call. = FALSE)
  }
  if (length(per) != 1L || is.na(per) || !is.finite(per) || per <= 0) {
    stop("per must be one positive, finite number.", call. = FALSE)
  }
  if (any(cases < 0, na.rm = TRUE) || any(!is.finite(cases) & !is.na(cases))) {
    stop("cases must contain non-negative finite values or NA.", call. = FALSE)
  }
  if (any(population <= 0, na.rm = TRUE) || any(!is.finite(population) & !is.na(population))) {
    stop("population must contain positive finite values or NA.", call. = FALSE)
  }
  (cases / population) * per
}
