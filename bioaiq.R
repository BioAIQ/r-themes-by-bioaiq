BIOAIQ_PURPLE <- "#693FCC"
BIOAIQ_GREEN  <- "#59CC3F"
BIOAIQ_ORANGE <- "#FA862D"
BIOAIQ_FOREST <- "#4B983C"
BIOAIQ_BLUE   <- "#3C5298"

BIOAIQ_PALETTE <- colorRampPalette(c(BIOAIQ_PURPLE, BIOAIQ_GREEN, BIOAIQ_ORANGE, BIOAIQ_FOREST, BIOAIQ_BLUE))(33)

theme_bioaiq <- function(base_size = 13, hide_x = FALSE, rotate_x = FALSE, legend_position = "right") {
  th <- theme_bw(base_size = base_size) + theme(
    plot.title = element_text(face = "bold", size = base_size + 3, hjust = 0.5),
    plot.subtitle = element_text(size = base_size, hjust = 0.5),
    axis.title = element_text(face = "bold", size = base_size),
    axis.text = element_text(colour = "black", size = base_size - 1),
    legend.position = legend_position,
    legend.title = element_text(face = "bold", size = base_size),
    legend.text = element_text(size = base_size - 1),
    panel.grid.major = element_line(colour = "grey90", linewidth = 0.3),
    panel.grid.minor = element_blank(),
    panel.border = element_rect(linewidth = 0.8, colour = "black"),
    panel.background = element_rect(fill = "white"),
    strip.background = element_rect(fill = "#693FCC", colour = NA),
    strip.text = element_text(colour = "white", face = "bold")
  )
  
  if (rotate_x) {
    th <- th + theme(axis.text.x = element_text(angle = 45, hjust = 1, vjust = 1))
  }
  if (hide_x) {
    th <- th + theme(axis.text.x = element_blank(), axis.ticks.x = element_blank(), axis.title.x = element_blank())
  }
  th
}
