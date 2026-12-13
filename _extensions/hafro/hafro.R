# hafro.R: ggplot2 theme and colour scales matching the Hafró slide template
#
# Usage in a deck (first chunk). The extension is in _extensions/hafro/ when
# copied by hand, or _extensions/jmburgos/hafro/ when installed from GitHub,
# so search for the file:
#   source(list.files("_extensions", "^hafro\\.R$", recursive = TRUE,
#                     full.names = TRUE)[1])
#
# Provides
#   theme_hafro()                       ggplot2 theme
#   hafro_cols                          named brand colours
#   hafro_pal(n)                        categorical palette (max 6 + grey)
#   scale_colour_hafro_d() / scale_fill_hafro_d()   categorical
#   scale_colour_hafro_c() / scale_fill_hafro_c()   sequential (light to dark blue)
#   scale_colour_hafro_div() / scale_fill_hafro_div() diverging (blue / amber)
#
# The categorical palette was checked for colour-vision deficiency
# (worst adjacent deutan Delta E 13 in OKLab x 100). Slot 4 (teal) has a
# contrast of 2.8:1 on white, so label it directly or keep the legend.

library(ggplot2)

hafro_cols <- c(
  blue  = "#0076a9",  # official, Pantone 7690 C
  grey  = "#5c6670",  # official, Pantone 431 C
  deep  = "#003b55",
  sky   = "#7fc4e3",
  mist  = "#f2f8fb",
  line  = "#dee1e2",
  ink   = "#1e2a33",
  amber = "#c98015"
)

# Fixed order; never cycle. Series 7+ should be grouped as "Other" (grey).
hafro_categorical <- c(
  "#0076a9",  # blue
  "#c98015",  # amber
  "#5a5fb5",  # indigo
  "#3aaa98",  # teal
  "#a8407a",  # plum
  "#7f8f22"   # olive
)

hafro_pal <- function(n = 6, other = FALSE) {
  if (n > length(hafro_categorical)) {
    stop("hafro_pal(): at most 6 categories. Group the rest as 'Other' ",
         "(use other = TRUE to append grey) or use small multiples.")
  }
  cols <- hafro_categorical[seq_len(n)]
  if (other) cols <- c(cols, hafro_cols[["grey"]])
  unname(cols)
}

# Use Barlow if it is installed, otherwise the default sans-serif
.hafro_font <- function() {
  fam <- getOption("hafro.font", "Barlow")
  if (requireNamespace("systemfonts", quietly = TRUE)) {
    ok <- fam %in% systemfonts::system_fonts()$family
    if (!ok) fam <- ""
  }
  fam
}

theme_hafro <- function(base_size = 16, base_family = .hafro_font(),
                        grid = "y", legend = "top") {
  ink <- hafro_cols[["ink"]]
  grey <- hafro_cols[["grey"]]
  line <- hafro_cols[["line"]]

  t <- theme_minimal(base_size = base_size, base_family = base_family) +
    theme(
      text = element_text(colour = ink),
      plot.title = element_text(face = "bold", size = rel(1.25),
                                colour = hafro_cols[["blue"]],
                                margin = margin(b = 4)),
      plot.subtitle = element_text(colour = grey, margin = margin(b = 10)),
      plot.caption = element_text(colour = grey, size = rel(0.7), hjust = 0),
      plot.title.position = "plot",
      plot.caption.position = "plot",
      axis.title = element_text(colour = grey, size = rel(0.85)),
      axis.text = element_text(colour = grey, size = rel(0.8)),
      axis.ticks = element_blank(),
      axis.line.x = element_line(colour = grey, linewidth = 0.4),
      panel.grid.minor = element_blank(),
      panel.grid.major = element_line(colour = line, linewidth = 0.35),
      legend.position = legend,
      legend.justification = "left",
      legend.title = element_text(colour = grey, size = rel(0.8)),
      legend.text = element_text(size = rel(0.85)),
      legend.key.size = unit(0.9, "lines"),
      strip.text = element_text(face = "bold", colour = hafro_cols[["deep"]],
                                hjust = 0, size = rel(0.9)),
      plot.background = element_rect(fill = "white", colour = NA),
      plot.margin = margin(10, 14, 10, 10)
    )

  if (grid == "y") t <- t + theme(panel.grid.major.x = element_blank())
  if (grid == "x") t <- t + theme(panel.grid.major.y = element_blank(),
                                  axis.line.x = element_blank())
  if (grid == "none") t <- t + theme(panel.grid.major = element_blank())
  t
}

# Dark variant for {.inverse} slides
theme_hafro_dark <- function(base_size = 16, base_family = .hafro_font(), ...) {
  theme_hafro(base_size = base_size, base_family = base_family, ...) +
    theme(
      text = element_text(colour = "white"),
      plot.title = element_text(colour = "white"),
      plot.subtitle = element_text(colour = "#c9d6de"),
      axis.text = element_text(colour = "#c9d6de"),
      axis.title = element_text(colour = "#c9d6de"),
      axis.line.x = element_line(colour = "#8fa9b8"),
      panel.grid.major = element_line(colour = "#1d5470"),
      legend.title = element_text(colour = "#c9d6de"),
      strip.text = element_text(colour = hafro_cols[["sky"]]),
      plot.background = element_rect(fill = hafro_cols[["deep"]], colour = NA)
    )
}

# Categorical scales
scale_colour_hafro_d <- function(..., other = FALSE) {
  discrete_scale("colour", palette = function(n) hafro_pal(n, other = other), ...)
}
scale_color_hafro_d <- scale_colour_hafro_d

scale_fill_hafro_d <- function(..., other = FALSE) {
  discrete_scale("fill", palette = function(n) hafro_pal(n, other = other), ...)
}

# Sequential: one hue, light to dark (brand blue tints)
scale_colour_hafro_c <- function(...) {
  scale_colour_gradientn(colours = c("#e6f1f6", "#80bad4", "#0076a9", "#003b55"), ...)
}
scale_color_hafro_c <- scale_colour_hafro_c

scale_fill_hafro_c <- function(...) {
  scale_fill_gradientn(colours = c("#e6f1f6", "#80bad4", "#0076a9", "#003b55"), ...)
}

# Diverging: blue / neutral grey / amber, centred on `midpoint`
.hafro_mid <- function(midpoint) {
  function(x, to = c(0, 1), from = range(x, na.rm = TRUE)) {
    scales::rescale_mid(x, to = to, from = from, mid = midpoint)
  }
}

.hafro_div <- c("#003b55", "#0076a9", "#9cc8dc", "#eef0f1", "#e8c48f", "#c98015", "#6b4208")

scale_colour_hafro_div <- function(..., midpoint = 0) {
  scale_colour_gradientn(colours = .hafro_div,
                         rescaler = .hafro_mid(midpoint), ...)
}
scale_color_hafro_div <- scale_colour_hafro_div

scale_fill_hafro_div <- function(..., midpoint = 0) {
  scale_fill_gradientn(colours = .hafro_div,
                       rescaler = .hafro_mid(midpoint), ...)
}
