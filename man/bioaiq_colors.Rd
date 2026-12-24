\name{bioaiq_colors}
\alias{bioaiq_colors}
\alias{BIOAIQ_PURPLE}
\alias{BIOAIQ_GREEN}
\alias{BIOAIQ_ORANGE}
\alias{BIOAIQ_FOREST}
\alias{BIOAIQ_BLUE}
\alias{BIOAIQ_PALETTE}
\docType{data}
\title{BioAIQ colors}
\format{
The base colors are single hex codes. \code{BIOAIQ_PALETTE} is a character
vector of 33 hex codes.
}
\usage{
BIOAIQ_PURPLE

BIOAIQ_GREEN

BIOAIQ_ORANGE

BIOAIQ_FOREST

BIOAIQ_BLUE

BIOAIQ_PALETTE
}
\description{
The five BioAIQ base colors, and a 33-color palette interpolated between them.
}
\examples{
library(ggplot2)

ggplot(iris, aes(Petal.Length, Sepal.Length, color = Petal.Length)) +
  geom_point() +
  scale_color_gradientn(colors = BIOAIQ_PALETTE) +
  theme_bioaiq()
}
\keyword{datasets}
