# I didn't set up JupyterHub in time for the start of the quarter, so we're
# kicking it off with Posit Cloud

# posit.cloud
# sign up > google > ucsb credentials
# new project > new rstudio project
# install.packages(c("tidyverse", "palmerpenguins", "ggthemes"))

# Start in the console

library(tidyverse)
library(palmerpenguins)
library(ggthemes)

penguins
# This is a _data frame_, also a _tibble_

glimpse(penguins)
View(penguins)

# Let's make a figure

ggplot(data = penguins)
# it's blank

# BEWARE TYPOS, EMBRACE PRECISION
ggplot(data = penguins,
       mapping = aes(x = flipper_length_mm, y = body_mass_g))
# x and y now, but no geometries

ggplot(data = penguins,
       mapping = aes(x = flipper_length_mm, y = body_mass_g)) +
  geom_point()
# a scatter plot! Notice the warning. It's not an error. ggplot is just giving
# you a heads up that some rows have missing values.

# Add aesthetics
ggplot(data = penguins,
       mapping = aes(x = flipper_length_mm, y = body_mass_g, color = species)) +
  geom_point()
# Color-code the points by species

# Add trendlines
ggplot(data = penguins,
       mapping = aes(x = flipper_length_mm, y = body_mass_g, color = species)) +
  geom_point() +
  geom_smooth(method = "lm")
# We'll introduce _regression_ (the statistical technique for estimating these
# lines) in week 5.

# How do we get one overall trendline, but keep the color coding of points?
ggplot(data = penguins,
       mapping = aes(x = flipper_length_mm, y = body_mass_g)) +
  geom_point(mapping = aes(color = species)) +
  geom_smooth(method = "lm")
# Aesthetics can be universal (in ggplot) or layer-specific

# Complement the colors with shapes
ggplot(data = penguins,
       mapping = aes(x = flipper_length_mm, y = body_mass_g)) +
  geom_point(mapping = aes(color = species, shape = species)) +
  geom_smooth(method = "lm")
# Notice the legend auto-updated

# Add labels
ggplot(data = penguins,
       mapping = aes(x = flipper_length_mm, y = body_mass_g)) +
  geom_point(mapping = aes(color = species, shape = species)) +
  geom_smooth(method = "lm") +
  labs(title = "Body mass and flipper length",
       subtitle = "Dimensions for Adelie, Chinstrap, and Gentoo Penguins",
       x = "Flipper length (mm)", y = "Body mass (g)",
       color = "Species", shape = "Species") +
  scale_color_colorblind()


