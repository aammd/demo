test_that("the plot plots", {
  g <- plot_network("a", simulate_mat(5))
  expect_s3_class(g, "ggplot")
})
