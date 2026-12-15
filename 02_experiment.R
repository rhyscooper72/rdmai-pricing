# R/02_experiment.R: vignettes + analysis test on SIMULATED answers (effects are made up)
library(readr); library(dplyr); library(ggplot2)
design <- read_csv("experiment/design.csv", show_col_types = FALSE)
stopifnot(nrow(design) == 6, !anyDuplicated(design$cell))
vignettes <- design |> mutate(text = paste(factor_line_offer, factor_line_setter))
write_csv(vignettes, "experiment/vignettes.csv")

set.seed(2026)
n <- 600
sim <- tibble(cell = sample(1:6, n, replace = TRUE)) |>
  left_join(design, by = "cell") |>
  mutate(fair = 5 - 0.8 * (offer != "same_price") + 0.6 * (offer == "discount_reason") - 0.2 * (setter == "agent") + rnorm(n, 0, 1.2),
         fair = pmin(pmax(round(fair), 1), 7))

cell_means <- sim |> group_by(offer, setter) |> summarise(mean_fair = mean(fair), n = n(), .groups = "drop")
print(cell_means)
ggsave("analysis/cell_means.png", ggplot(cell_means, aes(offer, mean_fair, colour = setter)) + geom_point(size = 3) + ylim(1, 7))

model <- lm(fair ~ offer + setter, data = sim)
print(summary(model)$coefficients)

stopifnot(all(sim$fair >= 1 & sim$fair <= 7), n_distinct(sim$cell) == 6)  # checks
print(power.t.test(delta = 0.5, sd = 1.2, power = 0.8))  # delta 0.5 is a placeholder
