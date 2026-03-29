#!/usr/bin/env Rscript
# Random Number Generator Script

generate_random_number <- function(min_val = 1, max_val = 100) {

  sample(min_val:max_val, 1)
}

generate_random_float <- function(min_val = 0.0, max_val = 1.0) {
  runif(1, min = min_val, max = max_val)
}

generate_multiple <- function(count, min_val = 1, max_val = 100) {
  sample(min_val:max_val, count, replace = TRUE)
}

main <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  

  min_val <- 1
  max_val <- 100
  count <- 1
  use_float <- FALSE
  
  i <- 1
  while (i <= length(args)) {
    if (args[i] == "--min" && i < length(args)) {
      min_val <- as.integer(args[i + 1])
      i <- i + 2
    } else if (args[i] == "--max" && i < length(args)) {
      max_val <- as.integer(args[i + 1])
      i <- i + 2
    } else if (args[i] == "--count" && i < length(args)) {
      count <- as.integer(args[i + 1])
      i <- i + 2
    } else if (args[i] == "--float") {
      use_float <- TRUE
      i <- i + 1
    } else if (args[i] == "--help" || args[i] == "-h") {
      cat("Usage: Rscript random_number_generator.R [options]\n")
      cat("\nOptions:\n")
      cat("  --min VALUE    Minimum value (default: 1)\n")
      cat("  --max VALUE    Maximum value (default: 100)\n")
      cat("  --count VALUE  Number of random values to generate (default: 1)\n")
      cat("  --float        Generate floating-point numbers\n")
      cat("  --help, -h     Show this help message\n")
      return(invisible(NULL))
    } else {
      i <- i + 1
    }
  }
  
  if (count == 1) {
    if (use_float) {
      result <- generate_random_float(min_val, max_val)
    } else {
      result <- generate_random_number(min_val, max_val)
    }
    cat("Random number:", result, "\n")
  } else {
    if (use_float) {
      results <- runif(count, min = min_val, max = max_val)
    } else {
      results <- generate_multiple(count, min_val, max_val)
    }
    cat("Random numbers:", paste(results, collapse = ", "), "\n")
  }
}

if (!interactive()) {
  main()
}
