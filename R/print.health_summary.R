#' Print a public health summary
#'
#' S3 print method for objects created by [summarize_health_data()].
#'
#' @param x A `health_summary` object.
#' @param ... Additional arguments passed to [print.data.frame()].
#'
#' @return Invisibly returns `x`.
#' @export
print.health_summary <- function(x, ...) {
  cat("Public Health Data Summary\n")
  print.data.frame(unclass(x), ...)
  invisible(x)
}
