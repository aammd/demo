test_that("simulated data has right shape", {

  m <- simulate_mat(5)
  expect_type(object = m, type = "list")
})
