\name{theme_bioaiq}
\alias{theme_bioaiq}
\title{BioAIQ theme for ggplot2}
\description{
A complete theme based on \code{\link[ggplot2]{theme_bw}}, with bold titles,
light major grid lines and BioAIQ purple facet strips.
}
\usage{
theme_bioaiq(
  base_size = 13,
  hide_x = FALSE,
  rotate_x = FALSE,
  legend_position = "right"
)
}
\arguments{
\item{base_size}{Base font size, in points.}

\item{hide_x}{If \code{TRUE}, hide the x-axis title, labels and ticks.}

\item{rotate_x}{If \code{TRUE}, rotate the x-axis labels by 45 degrees.}

\item{legend_position}{Legend position: \code{"right"}, \code{"left"},
\code{"top"}, \code{"bottom"} or \code{"none"}.}
}
\value{
A ggplot2 theme object, to add to a plot.
}
\examples{
library(ggplot2)

ggplot(iris, aes(Species, Sepal.Length, fill = Species)) +
  geom_boxplot() +
  scale_fill_manual(values = c(BIOAIQ_PURPLE, BIOAIQ_GREEN, BIOAIQ_ORANGE)) +
  theme_bioaiq()
}
\seealso{
\link{bioaiq_colors}
}
