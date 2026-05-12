library(tidyverse)
library(terra)
library(tidyterra)

# Read data
bathy <- rast("blue-whale-sbc/bathy_sbc.tif")
whales <- vect("blue-whale-sbc/blue_whale_sbc.shp")

bathy
whales

# Mask land — set elevations >= 0 to NA
bathy_ocean <- classify(bathy, cbind(0, Inf, NA))

ggplot() +
  geom_spatraster(data = bathy_ocean) +
  geom_spatvector(data = whales, shape = 21, fill = "orange", color = "white",
                  size = 2, alpha = 0.8) +
  scale_fill_gradient(
    low = "#08306b", high = "#c6dbef",
    name = "Elevation (m)",
    na.value = "#B8975A"
  )

# Extract bathymetry at whale observations and drop on-land points (elevation NA)
whale_bathy <- extract(bathy_ocean, whales)

whales <- whales %>%
  mutate(bathy = whale_bathy$z) %>%
  filter(!is.na(bathy))

mean_bathy <- mean(whales$bathy)

ggplot(whales, aes(x = bathy)) +
  geom_histogram(binwidth = 50, fill = "skyblue", color = "#08306b") +
  geom_vline(xintercept = mean_bathy, color = "#08306b", linewidth = 1.5) +
  labs(
    x = "Depth (m)",
    y = "Count"
  ) +
  theme_minimal()

# Re-plot map with contour line at mean whale depth
mean_contour <- as.contour(bathy_ocean, levels = mean_bathy)

ggplot() +
  geom_spatraster(data = bathy_ocean) +
  geom_spatvector(data = whales, shape = 21, fill = "orange", color = "white",
                  size = 2, alpha = 0.8) +
  geom_spatvector(data = mean_contour, color = "white", linewidth = 0.8) +
  scale_fill_gradient(
    low = "#08306b", high = "#c6dbef",
    name = "Elevation (m)",
    na.value = "#B8975A"
  )

