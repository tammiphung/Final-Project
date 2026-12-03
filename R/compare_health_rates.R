#' Compare public health rates across groups
#'
#' Groups rows by a categorical column, adds event counts and population
#' within each group, and calculates a rate for each group.
#'
#' @param data A data frame containing group, event-count, and population columns.
#' @param group Name of the grouping column, supplied as a character string.
#' @param cases Name of the event-count column, supplied as a character string.
#' @param population Name of the population column, supplied as a character string.
#' @param per Rate multiplier. Defaults to 100000.
#'
#' @return A data frame with one row per group and columns `group`, `total_cases`,
#'   `total_population`, and `rate`.
#' @examples
#' health <- data.frame(
#'   region = c("North", "North", "South"),
#'   cases = c(10, 15, 20), population = c(4000, 6000, 8000)
#' )
#' compare_health_rates(health, "region", "cases", "population")
#' @export
compare_health_rates <- function(data, group, cases, population, per = 100000) {
  if (!is.data.frame(data)) stop("data must be a data frame.", call. = FALSE)
  columns <- c(group, cases, population)
  if (length(columns) != 3L || any(!vapply(columns, is.character, logical(1))) ||
      any(lengths(list(group, cases, population)) != 1L) || any(!columns %in% names(data))) {
    stop("group, cases, and population must each name an existing column.", call. = FALSE)
  }
  if (!is.numeric(data[[cases]]) || !is.numeric(data[[population]])) {
    stop("The cases and population columns must be numeric.", call. = FALSE)
  }
  groups <- unique(data[[group]])
  groups <- groups[!is.na(groups)]
  rows <- lapply(groups, function(value) {
    selected <- data[!is.na(data[[group]]) & data[[group]] == value, , drop = FALSE]
    total_cases <- sum(selected[[cases]], na.rm = TRUE)
    total_population <- sum(selected[[population]], na.rm = TRUE)
    if (all(is.na(selected[[cases]]))) total_cases <- NA_real_
    if (all(is.na(selected[[population]]))) total_population <- NA_real_
    data.frame(
      group = as.character(value),
      total_cases = total_cases,
      total_population = total_population,
      rate = calculate_rate(total_cases, total_population, per = per),
      stringsAsFactors = FALSE
    )
  })
  if (length(rows) == 0L) {
    return(data.frame(group = character(), total_cases = numeric(),
                      total_population = numeric(), rate = numeric()))
  }
  result <- do.call(rbind, rows)
  rownames(result) <- NULL
  result
}
