# Regenerates the README images. Run from the repository root:
#   Rscript man/figures/make_figures.R
library(ggplot2)
source("bioaiq.R")

out <- "man/figures"
base <- c(purple = BIOAIQ_PURPLE, green = BIOAIQ_GREEN, orange = BIOAIQ_ORANGE,
          forest = BIOAIQ_FOREST, blue = BIOAIQ_BLUE)

svg_file <- function(name, w, h, body) {
  writeLines(c(
    sprintf('<svg xmlns="http://www.w3.org/2000/svg" width="%d" height="%d" viewBox="0 0 %d %d">', w, h, w, h),
    body, "</svg>"), file.path(out, name))
}

for (n in names(base)) {
  svg_file(paste0(n, ".svg"), 120, 40,
           sprintf('<rect width="120" height="40" rx="6" fill="%s"/>', base[[n]]))
}

w <- 24L
svg_file("palette.svg", w * length(BIOAIQ_PALETTE), 60L,
         sprintf('<rect x="%d" width="%d" height="60" fill="%s"/>',
                 (seq_along(BIOAIQ_PALETTE) - 1L) * w, w, BIOAIQ_PALETTE))

p <- ggplot(mpg[mpg$class %in% c("compact", "midsize", "minivan", "pickup", "suv"), ],
            aes(class, hwy, fill = class)) +
  geom_boxplot() +
  facet_wrap(~year) +
  scale_fill_manual(values = unname(base)) +
  labs(title = "Highway fuel economy", subtitle = "ggplot2::mpg",
       x = "Class", y = "Miles per gallon", fill = "Class") +
  theme_bioaiq(rotate_x = TRUE)
ggsave(file.path(out, "example.png"), p, width = 9, height = 5, dpi = 150,
       type = "cairo")  # the default macOS device shifts the colors
