
setwd("/Users/patricioromero/Downloads/Data 606 /DATA606-Final-Project/03-Presentation")

library(dplyr)
library(ggplot2)
library(scales)
library(broom)
library(readr)

# 1. Load original API data

cache_file <- file.path(
  tools::R_user_dir("DATA606FinalProject", which = "cache"),
  "jr24-e7cr-electricity.rds"
)

stopifnot(file.exists(cache_file))

raw <- readRDS(cache_file)

clean <- raw |>
  transmute(
    borough = toupper(trimws(borough)),
    consumption_mwh = parse_number(
      as.character(consumption_kwh)
    ) / 1000,
    current_charges = parse_number(
      as.character(current_charges)
    )
  ) |>
  filter(
    borough %in% c(
      "BRONX", "BROOKLYN", "MANHATTAN",
      "QUEENS", "STATEN ISLAND"
    ),
    is.finite(consumption_mwh),
    is.finite(current_charges)
  ) |>
  mutate(
    borough = factor(
      borough,
      levels = c(
        "BRONX", "BROOKLYN", "MANHATTAN",
        "QUEENS", "STATEN ISLAND"
      )
    )
  )

# 2. Original regression model

model <- lm(
  current_charges ~ consumption_mwh + borough,
  data = clean
)

coef_plot <- tidy(model, conf.int = TRUE) |>
  filter(grepl("^borough", term)) |>
  mutate(
    borough = tools::toTitleCase(
      tolower(sub("^borough", "", term))
    ),
    label_x = ifelse(
      estimate >= 0,
      conf.high + 65,
      conf.low - 65
    ),
    label_align = ifelse(estimate >= 0, 0, 1),
    label = paste0(
      ifelse(estimate >= 0, "+", "-"),
      dollar(abs(estimate), accuracy = 0.01)
    )
  )

# 3. Generate the improved chart

p_coef <- ggplot(
  coef_plot,
  aes(x = estimate, y = reorder(borough, estimate))
) +
  geom_vline(
    xintercept = 0,
    colour = "#AEC0D5",
    linetype = "dashed",
    linewidth = 0.8
  ) +
  geom_errorbar(
    aes(xmin = conf.low, xmax = conf.high),
    orientation = "y",
    width = 0.20,
    linewidth = 1.3,
    colour = "#71D5E5"
  ) +
  geom_point(
    size = 5,
    colour = "#F1F5F9"
  ) +
  geom_text(
    aes(
      x = label_x,
      label = label,
      hjust = label_align
    ),
    size = 6.5,
    fontface = "bold",
    colour = "#F1F5F9"
  ) +
  scale_x_continuous(
    labels = label_dollar(),
    breaks = c(-500, 0, 500, 1000)
  ) +
  coord_cartesian(
    xlim = c(
      min(coef_plot$label_x) - 330,
      max(coef_plot$label_x) + 330
    ),
    clip = "off"
  ) +
  labs(
    x = "Difference from Bronx (USD)",
    y = NULL,
    subtitle = "At the same electricity consumption",
    caption = "Conventional 95% confidence intervals"
  ) +
  theme_minimal(base_size = 18, base_family = "Arial") +
  theme(
    plot.background = element_rect(
      fill = "#0B1728", colour = NA
    ),
    panel.background = element_rect(
      fill = "#0B1728", colour = NA
    ),
    panel.grid.major = element_line(
      colour = "#29465F", linewidth = 0.4
    ),
    panel.grid.minor = element_blank(),
    axis.text.y = element_text(
      size = 18,
      face = "bold",
      colour = "#F1F5F9"
    ),
    axis.text.x = element_text(
      size = 15,
      colour = "#AEC0D5"
    ),
    axis.title.x = element_text(
      size = 18,
      face = "bold",
      colour = "#F1F5F9",
      margin = margin(t = 12)
    ),
    plot.subtitle = element_text(
      size = 16,
      colour = "#71D5E5"
    ),
    plot.caption = element_text(
      size = 12,
      colour = "#AEC0D5"
    ),
    plot.margin = margin(12, 18, 12, 18)
  )

dir.create("figures", showWarnings = FALSE)

ggsave(
  "figures/regression_coefficients_v2.png",
  plot = p_coef,
  width = 9,
  height = 5,
  dpi = 300,
  bg = "#0B1728"
)

print(p_coef)

# 4. Update the QMD automatically

qmd_file <- "DATA606_Presentation.qmd"

file.copy(
  qmd_file,
  "DATA606_Presentation.qmd.backup",
  overwrite = FALSE
)

qmd <- readLines(qmd_file, warn = FALSE)

stopifnot(any(grepl(
  "regression_coefficients(_v2)?\\.png",
  qmd
)))

qmd <- gsub(
  "regression_coefficients\\.png",
  "regression_coefficients_v2.png",
  qmd
)

writeLines(qmd, qmd_file)

# 5. Increase chart size inside slide 7

css_file <- "styles2.css"

stopifnot(file.exists(css_file))

file.copy(
  css_file,
  "styles2.css.backup",
  overwrite = FALSE
)

cat(
  '
/* SLIDE 7 - ENLARGED REGRESSION GRAPH */

.reveal .slides section#multiple-linear-regression img {
  width: 100% !important;
  height: 390px !important;
  max-width: 100% !important;
  max-height: 390px !important;
  object-fit: contain !important;
  display: block !important;
  margin: 10px auto !important;
}

.reveal .slides section#multiple-linear-regression .chart,
.reveal .slides section#multiple-linear-regression .chart-panel {
  height: auto !important;
  max-height: none !important;
  overflow: visible !important;
}
',
file = css_file,
append = TRUE
)

# 6. Render the updated presentation

stopifnot(
  file.exists("figures/regression_coefficients_v2.png")
)

status <- system(
  "quarto render DATA606_Presentation.qmd --to revealjs"
)

if (status == 0) {
  browseURL(
    normalizePath("DATA606_Presentation.html")
  )
} else {
  stop("Quarto rendering failed.")
}
