if (interactive()) {
  source("scripts/setup.R")
  path_pre <- glue("out/")
} else {
  source("./code/scripts/setup.R")
  path_pre <- glue("code/out/")
}

option_list <- list(
  make_option(c("--alpha"), type="integer", default=5),
  make_option(c("--iterations"), type="integer", default=1000)
)
opt <- parse_args(OptionParser(option_list=option_list))
iterations <- opt$iterations
alpha <- opt$alpha

results_lookup <- expand.grid(
  method = c("pipep", "pipepmcp")
)

results <- list()
for (i in 1:nrow(results_lookup)) {
  results[[i]] <- readRDS(glue("{rds_dir}/{alpha}/{iterations}/original/sparse1_autoregressive_0_100_101_gaussian_100_{results_lookup[i,'method']}.rds"))
}
res <- bind_rows(results) %>%
  mutate(
    method = method_labels[method]
  )

tab <- res %>%
  mutate(
    abs_truth = abs(truth),
    covered = lower <= truth & upper >= truth
  ) %>%
  ## Coverage within each dataset, then the mean across datasets with its
  ## Monte Carlo standard error (SD across datasets / sqrt(# of datasets))
  group_by(method, abs_truth, iteration) %>%
  summarise(coverage = mean(covered), .groups = "drop") %>%
  group_by(method, abs_truth) %>%
  summarise(
    coverage = sprintf("%.1f%% (%.2f)", mean(coverage) * 100, sd(coverage) / sqrt(n()) * 100),
    .groups = "drop"
  ) %>%
  pivot_wider(names_from = method, values_from = coverage)


# Render only the tabular (no table env), write to file
out_file <- glue("{path_pre}tableE1.tex")

# write the kable as before
colnames(tab)[1] <- "beta"
kbl(
  tab,
  format    = "latex",
  booktabs  = TRUE,
  align     = rep("c", ncol(tab)),
  escape    = TRUE,
  sanitize.colnames.function = identity,
  digits    = 3,
  table.envir = NULL,
  linesep     = ""
) %>%
  add_header_above(c(" " = 1, "Coverage (%)" = 2)) %>%
  write(out_file)

# now read it back, replace "beta" with "$|\\beta|$" and overwrite
tex <- readLines(out_file)
tex <- gsub("\\bbeta\\b", "\\$|\\\\beta|\\$", tex)
writeLines(tex, out_file)

