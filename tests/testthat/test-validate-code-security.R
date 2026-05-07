test_that("safe R code is not blocked", {
  for (code in c("1 + 1",
                 "mean(mtcars$mpg)",
                 "x <- rnorm(100); summary(x)",
                 "ggplot2::ggplot(mtcars, ggplot2::aes(mpg, hp))",
                 "")) {
    result <- ClaudeR:::validate_code_security(code)
    expect_false(result$blocked, info = code)
  }
})

test_that("system command calls are blocked", {
  for (code in c("system('rm -rf /')",
                 "system2('ls', '-la')",
                 "shell('dir')",
                 "shell.exec('http://example.com')")) {
    result <- ClaudeR:::validate_code_security(code)
    expect_true(result$blocked, info = code)
    expect_match(result$reason, "System command", fixed = FALSE)
  }
})

test_that("direct terminal access via rstudioapi is blocked", {
  result <- ClaudeR:::validate_code_security("rstudioapi::terminalCreate()")
  expect_true(result$blocked)
  expect_match(result$reason, "terminal")
})

test_that("dangerous file deletion patterns are blocked", {
  blocked_examples <- c(
    'unlink("*")',
    'unlink("foo", recursive = TRUE)',
    'unlink("foo", force = TRUE)',
    'file.remove("*")'
  )
  for (code in blocked_examples) {
    result <- ClaudeR:::validate_code_security(code)
    expect_true(result$blocked, info = code)
    expect_match(result$reason, "file deletion", ignore.case = TRUE)
  }
})

test_that("targeted file deletion of a single named file is allowed", {
  # Removing one specific file (no wildcard, no recursive/force) is permitted;
  # the security gate only blocks the broad-blast variants.
  result <- ClaudeR:::validate_code_security('file.remove("scratch.tmp")')
  expect_false(result$blocked)
})
