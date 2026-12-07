if (interactive()) {
  source("scripts/setup.R")
} else {
  source("./code/scripts/setup.R")
}

option_list <- list(
  make_option(c("--alpha"), type="integer", default=5),
  make_option(c("--iterations"), type="integer", default=1000),
  make_option(c("-d", "--desparsified"), action="store_true", default=FALSE)
)
opt <- parse_args(OptionParser(option_list=option_list))
iterations <- opt$iterations
alpha <- opt$alpha
desparsified <- opt$desparsified

methods <- c("pipep", "selectiveinferenceS")
if (desparsified) methods <- c(methods, "desparsified")

results_lookup <- expand.grid(
  method = methods,
  n = c(50, 100, 400)
)

results <- list()
for (i in 1:nrow(results_lookup)) {
  results[[i]] <- readRDS(glue("{rds_dir}/{alpha}/{iterations}/original/laplace_autoregressive_0_{results_lookup[i,'n']}_101_gaussian_100_{results_lookup[i,'method']}.rds"))
}
results <- bind_rows(results) %>%
  mutate(
    method = method_labels[method]
  )

results_per_sim <- results %>%
  group_by(method, n, iteration) %>%
  mutate(index = 1:n()) %>%
  ungroup() %>%
  filter(index == 1) %>%
  dplyr::select(method, n, time)

results <- results %>%
  mutate(n = factor(n, levels = c(50, 100, 400)))

results_per_sim <- results_per_sim %>%
  mutate(n = factor(n, levels = c(50, 100, 400)))

colors <- colors[1:3]

fill_scale <- scale_fill_manual(
  values = colors,
  name = "Sample Size",
  labels = c("50", "100", "400")
)

color_scale <- scale_color_manual(
  values = colors,
  name = "Sample Size",
  labels = c("50", "100", "400")
)

wrap <- function(x) str_wrap(x, width = 11)

## Coverage
p1 <- results %>%
  filter(!is.na(estimate)) %>%
  mutate(covered = lower <= truth & upper >= truth) %>%
  group_by(method, iteration, n) %>%
  summarise(coverage = mean(covered, na.rm = TRUE)) %>%
  ungroup() %>%
  ggplot(aes(x = method, y = coverage, fill = n)) +
  geom_violin(color = NA) +
  geom_hline(yintercept = 1 - (alpha / 100)) +
  fill_scale +
  ylab("Coverage") +
  xlab("Method") +
  theme_minimal() +
  scale_x_discrete(labels = wrap) +
  coord_cartesian(ylim = c(0.75, 1))

p2 <- results_per_sim %>%
  group_by(method, n) %>%
  summarise(avg_runtime = mean(time)) %>%
  ggplot(aes(x = method, y = avg_runtime, fill = n, color = n)) +
  geom_col(position = "dodge") +
  fill_scale + color_scale +
  ylab("Avg Time (s)") +
  xlab("Method") +
  theme_minimal() +
  guides(color = "none") +
  scale_x_discrete(labels = wrap)

## Median width. The axis is cut at width_limit; a bar taller than that is drawn
## up to the limit and finished with an upward arrow tip to show it continues.
width_limit <- 30
tip_height <- 3
widths <- results %>%
  mutate(width = upper - lower) %>%
  group_by(method, n) %>%
  summarise(width = median(width, na.rm = TRUE)) %>%
  ungroup()

## Horizontal centre of each dodged bar: methods sit at 1, 2, ... and the bars
## for the sample sizes share a total width of 0.9 around each.
bar_width <- 0.9 / nlevels(widths$n)
tips <- widths %>%
  filter(width > width_limit) %>%
  mutate(
    centre = as.integer(factor(method, levels = sort(unique(widths$method)))) +
      (as.integer(n) - (nlevels(n) + 1) / 2) * bar_width,
    bar = paste(method, n)
  ) %>%
  reframe(
    x = centre + c(-0.5, 0, 0.5) * bar_width,
    y = width_limit + c(0, tip_height, 0),
    .by = c(bar, n)
  )

p3 <- widths %>%
  ggplot(aes(x = method, y = pmin(width, width_limit), fill = n)) +
  geom_col(position = "dodge") +
  geom_polygon(data = tips, aes(x = x, y = y, group = bar, fill = n), inherit.aes = FALSE, show.legend = FALSE) +
  fill_scale +
  ylab(expression(`Med Width`)) +
  xlab("Method") +
  theme_minimal() +
  scale_y_continuous(breaks = seq(0, width_limit, by = 10)) +
  scale_x_discrete(labels = wrap)


if (interactive()) {
  pdf("out/figure7R.pdf", height = 3.3, width = 4.2)
} else {
  pdf("code/out/figure7R.pdf", height = 3.3, width = 4.2)
}
(p1 / p3 / p2) + plot_layout(guides = "collect", axes = "collect")
invisible(dev.off())
