if (interactive()) {
  source("scripts/setup.R")
} else {
  source("./code/scripts/setup.R")
}

option_list <- list(
  make_option(c("--alpha"), type="integer", default=5),
  make_option(c("--iterations"), type="integer", default=1000)
)
opt <- parse_args(OptionParser(option_list=option_list))
iterations <- opt$iterations
alpha <- opt$alpha

results_lookup <- expand.grid(
  n = c(50, 100, 400, 1000),
  dist = c("laplace", "t", "normal", "uniform", "beta", "sparse3", "sparse2", "sparse1"),
  method = "pipep"
)

results <- list()
for (i in 1:nrow(results_lookup)) {
  results[[i]] <- readRDS(glue("{rds_dir}/{alpha}/{iterations}/original/{results_lookup[i,'dist']}_autoregressive_0_{results_lookup[i,'n']}_101_gaussian_100_{results_lookup[i,'method']}.rds"))
}
results <- bind_rows(results) %>%
  mutate(method = method_labels[method])

ps <- list(
  "laplace" = qlaplace((1:101) / (101 + 1), rate = 1),
  "t" = qt((1:101) / (101 + 1), df = 4),
  "normal" = qnorm((1:101) / (101 + 1), sd = 1),
  "uniform" = qunif((1:101) / (101 + 1), -1, 1),
  "beta" = qbeta((1:101) / (101 + 1),  .1, .1) - .5,
  "sparse3" = c(qnorm((1:51) / 52, sd = 1), rep(0, 50)),
  "sparse2" = c(qnorm((1:31) / 32, sd = 1), rep(0, 70)),
  "sparse1" = c(rep(c(rep(0.5, 3), 1, 2), 2) * c(rep(1, 5), rep(-1, 5)), rep(0, 91)),
  " " = c()
)
ps <- lapply(ps, function(x) if (!is.null(x)) {x / max(abs(x))})

table_results <- results %>%
  rename(Distribution = distribution) %>%
  mutate(covered = lower <= truth & truth <= upper) %>%
  ## Average coverage within each dataset, then the mean across datasets with
  ## its Monte Carlo standard error (SD across datasets / sqrt(# of datasets))
  group_by(Distribution, method, n, iteration) %>%
  summarise(coverage = mean(covered), .groups = "drop") %>%
  group_by(Distribution, method, n) %>%
  summarise(se = sd(coverage) / sqrt(n()), coverage = mean(coverage)) %>%
  ungroup() %>%
  mutate(coverage = sprintf("%.1f%% (%.2f)", coverage * 100, se * 100)) %>%
  dplyr::select(!se) %>%
  pivot_wider(names_from = n, values_from = coverage) %>%
  mutate(
    ` ` = "",
    Distribution = stringr::str_to_title(Distribution),
    distribution_order = factor(Distribution, levels = stringr::str_to_title(names(ps))),
    Method = method_labels[method]
  ) %>%
  arrange(distribution_order, Method) %>%
  dplyr::select(` `, Distribution, Method, `50`, `100`, `400`, `1000`) %>%
  group_by(Distribution) %>%
  mutate(
    Distribution = ifelse(dplyr::row_number() == 2, " ", Distribution),
    Distribution = factor(Distribution, levels = stringr::str_to_title(names(ps)))
  ) %>%
  dplyr::select(!Method)


ps <- ps[stringr::str_to_lower(table_results$Distribution)]
names(ps) <- paste0('distribution_table_', letters[1:length(ps)])

# Assuming wide_data is your data frame
if (interactive()) {
  path_pre <- "out/"
} else {
  path_pre <- "code/out/"
}
kbl(table_results,
    format = "latex",
    align = "ccccc",  # Alignments for the columns
    booktabs = TRUE,
    digits = 3,
    linesep = "",
    table.envir = NULL) %>%
  add_header_above(c("  " = 2, "Sample Size" = 4)) %>%
  column_spec(1, image = spec_hist(ps, breaks = 20, dir='out', file_type='pdf', file = glue("./{path_pre}{names(ps)}.pdf"))) %>%
  stringr::str_replace_all('file:.*?/out/', '') %>%
  write(glue('{path_pre}/table1.tex'))

