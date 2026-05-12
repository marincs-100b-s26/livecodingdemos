library(tidyverse)
library(sf)

world <- rnaturalearth::ne_countries(returnclass = "sf")

# Map 1: Mercator, north-up, centered on 0° longitude
ggplot(world) +
  geom_sf() +
  coord_sf(crs = "+proj=merc +lon_0=0") +
  labs(title = "Mercator (centered 0°)")

# Map 2: Equal Earth, north-up, centered on 0° longitude
ggplot(world) +
  geom_sf() +
  coord_sf(crs = "+proj=eqearth +lon_0=0") +
  labs(title = "Equal Earth (centered 0°)")

# Map 3: Equal Earth, south-up — achieved by flipping the y-axis
ggplot(world) +
  geom_sf() +
  coord_sf(crs = "+proj=eqearth +lon_0=0") +
  scale_y_continuous(trans = "reverse") +
  labs(title = "Equal Earth, South-Up")

# Map 4: Mollweide centered on the Pacific (lon_0=180)
ggplot(world) +
  geom_sf() +
  coord_sf(crs = "+proj=moll +lon_0=180") +
  labs(title = "Mollweide (centered Pacific)")
