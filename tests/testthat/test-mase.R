# MASE: sorting by time and column names

sorted <- data.frame(Year = 2001:2006,
                     measured = c(1, 3, 2, 6, 10, 9),
                     simulated = c(2, 3, 4, 6, 9, 9))
shuffled <- sorted[c(4, 1, 6, 3, 5, 2), ]
# MAE = mean(1, 0, 2, 0, 1, 0). Naive errors = 2, 1, 4, 4, 1
expected <- mean(c(1, 0, 2, 0, 1, 0)) / mean(c(2, 1, 4, 4, 1))

test_that("MASE sorts by time, given as a column or as its name", {
  expect_equal(MASE(sorted, measured, simulated)$MASE, expected)
  expect_equal(MASE(sorted, measured, simulated, time = "Year")$MASE, expected)
  expect_equal(MASE(shuffled, measured, simulated, time = "Year")$MASE, expected)
  expect_equal(MASE(shuffled, measured, simulated, time = Year)$MASE, expected)
  expect_equal(MASE(shuffled, measured, simulated, time = shuffled$Year)$MASE, expected)
  column <- "Year"
  expect_equal(MASE(shuffled, measured, simulated, time = column)$MASE, expected)
  names(shuffled)[1] <- "time"
  expect_equal(MASE(shuffled, measured, simulated, time = time)$MASE, expected)
  expect_equal(MASE(shuffled, measured, simulated, time = "time")$MASE, expected)
})

test_that("MASE uses the columns given in obs and pred", {
  # Other columns called obs and pred are not used
  other <- cbind(sorted, obs = 1:6, pred = 6:1)
  expect_equal(MASE(other, measured, simulated)$MASE, expected)
  expect_equal(MASE(other, measured, simulated, time = "Year")$MASE, expected)
})

test_that("MASE sorts by time with other arguments", {
  # Naive errors two years apart = 1, 3, 8, 3
  expect_equal(MASE(shuffled, measured, simulated, time = "Year", naive_step = 2)$MASE, 
               mean(c(1, 0, 2, 0, 1, 0)) / mean(c(1, 3, 8, 3)))
  expect_equal(MASE(shuffled, measured, simulated, time = "Year", oob_mae = 2)$MASE, 
               mean(c(1, 0, 2, 0, 1, 0)) / 2)
  shuffled$measured[shuffled$Year == 2003] <- NA
  expect_equal(MASE(shuffled, measured, simulated, time = "Year")$MASE, 
               mean(c(1, 0, 0, 1, 0)) / mean(c(2, 4, 1)))
})

test_that("MASE stops when time is not a column", {
  expect_error(MASE(sorted, measured, simulated, time = "Month"), "must be a column")
  expect_error(MASE(sorted, measured, simulated, time = Month), "Month")
})
