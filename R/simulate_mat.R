#' Simulate a fake matrix
#'
#' this function is used for testing and demonstrating a plotting function
#'
#' @param n the size of the matrix
#'
#' @returns a list of one matrix
#' @export
simulate_mat <- function(n){
  m <- matrix(sample(0:1, replace = TRUE, size = n*n), ncol = n, nrow = n)
  diag(m) <- 0
  list(a = m)
}
