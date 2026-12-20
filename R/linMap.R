#' Proportion Mapping Function
#'
#' This function changes the score to percentage ranking.
#'
#' @param x A numeric vector; this is the input score vector.
#' @param from A numerical value; this is the lower bound.
#' @param to A numerical value; this is the upper bound.
#' @return A numeric vector with percentage ranking scores.
#'
#' @examples
#' data("rawdata", package = "simKAP")
#'
#' new_score <- linMap(rawdata$recip_epts, 1, 100)
#' @importFrom stats na.omit
#' @export


linMap <- function(x, from, to) {
    (x - min(stats::na.omit(x))) / max(stats::na.omit(x) - min(stats::na.omit(x))) * (to - from) + from
}
