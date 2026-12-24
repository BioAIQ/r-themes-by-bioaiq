# R themes by BioAIQ

A [ggplot2](https://ggplot2.tidyverse.org) theme and color palette with the BioAIQ visual identity.

![Example plot using theme_bioaiq](man/figures/example.png)

## Color palette

### Base colors

| Color | Name | Hex | RGB | R constant |
|:-----:|:-----|:----|:----|:-----------|
| ![Purple](man/figures/purple.svg) | Purple | `#693FCC` | 105, 63, 204 | `BIOAIQ_PURPLE` |
| ![Green](man/figures/green.svg) | Green | `#59CC3F` | 89, 204, 63 | `BIOAIQ_GREEN` |
| ![Orange](man/figures/orange.svg) | Orange | `#FA862D` | 250, 134, 45 | `BIOAIQ_ORANGE` |
| ![Forest](man/figures/forest.svg) | Forest | `#4B983C` | 75, 152, 60 | `BIOAIQ_FOREST` |
| ![Blue](man/figures/blue.svg) | Blue | `#3C5298` | 60, 82, 152 | `BIOAIQ_BLUE` |

### Extended palette

`BIOAIQ_PALETTE` interpolates the base colors into 33 shades, for plots with many categories.

![BIOAIQ_PALETTE, 33 colors](man/figures/palette.svg)

<details>
<summary>All 33 hex codes</summary>

```text
#693FCC #6750BA #6562A8 #627397 #618585 #5F9773 #5DA862 #5ABA50
#59CC3F #6DC33C #81BA3A #95B138 #A9A936 #BDA033 #D19731 #E58E2F
#FA862D #E4882E #CE8A30 #B88C32 #A28F34 #8C9136 #769338 #60953A
#4B983C #498F47 #478653 #457D5E #437569 #416C75 #3F6381 #3D5A8C
#3C5298
```

</details>

## Installation

```r
install.packages("remotes")
remotes::install_github("BioAIQ/r-themes-by-bioaiq")
```

The repository is called `r-themes-by-bioaiq`, but the package is called `bioaiq`.

## Usage

```r
library(ggplot2)
library(bioaiq)

ggplot(iris, aes(Species, Sepal.Length, fill = Species)) +
  geom_boxplot() +
  scale_fill_manual(values = c(BIOAIQ_PURPLE, BIOAIQ_GREEN, BIOAIQ_ORANGE)) +
  theme_bioaiq()
```

With five groups or fewer, use the base colors as above: neighboring shades in `BIOAIQ_PALETTE` look very similar.

For a continuous variable:

```r
scale_color_gradientn(colors = BIOAIQ_PALETTE)
```

To use the theme for every plot in a session:

```r
theme_set(theme_bioaiq())
```

## `theme_bioaiq()` options

| Argument | Default | Description |
|:---------|:--------|:------------|
| `base_size` | `13` | Base font size, in points |
| `hide_x` | `FALSE` | Hide the x-axis title, labels and ticks |
| `rotate_x` | `FALSE` | Rotate the x-axis labels by 45° |
| `legend_position` | `"right"` | Legend position: `"right"`, `"left"`, `"top"`, `"bottom"` or `"none"` |

## License

[Apache License 2.0](LICENSE)
