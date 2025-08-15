#' plot a single network
#'
#' @param university
#' @param network_list
#'
#' @returns a plot of a network
#' @export
plot_network <-  function(university, network_list) {

  ## index the network list for the selected university
  one_uni_matrix = network_list[[university]]

  graph <- tidygraph::as_tbl_graph(one_uni_matrix) |>
    dplyr::mutate(degree = tidygraph::centrality_degree(mode = 'in'))

  # plot using ggraph
  one_uni_plot <- ggraph::ggraph(graph, layout = 'circle') +
    ggraph::geom_edge_fan(ggplot2::aes(alpha = ggplot2::after_stat(index)), show.legend = FALSE) +
    ggraph::geom_node_point(ggplot2::aes(size = degree)) +
    ggraph::theme_graph(foreground = 'steelblue',
                fg_text_colour = 'white')

  return(one_uni_plot)
}


