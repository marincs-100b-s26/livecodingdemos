library(rerddap)
library(terra)

# Bounding box for Santa Barbara Channel
lon <- c(-120.5, -118.8)
lat <- c(33.85, 34.5)

# NOAA CoastWatch ERDDAP — browse datasets at https://coastwatch.pfeg.noaa.gov/erddap/
noaa <- "https://coastwatch.pfeg.noaa.gov/erddap/"

# Fetch high-resolution bathymetry grid (SRTM30_PLUS, ~900 m resolution)
bathy_info <- info("srtm30plus_LonPM180", url = noaa)

bathy_raw <- griddap(
  bathy_info,
  longitude = lon,
  latitude = lat,
  fields = "z"
)

# Convert to terra SpatRaster and reproject to Albers Equal Area (EPSG:5070)
bathy_rast <- rast(bathy_raw$summary$filename) |>
  project("+proj=aea +lat_1=33.8 +lat_2=34.5 +lat_0=34.15 +lon_0=-120.0 +x_0=0 +y_0=0 +datum=NAD83 +units=m +no_defs")

writeRaster(bathy_rast, "blue-whale-sbc/bathy_sbc.tif", overwrite = TRUE)
cat("Bathymetry raster written to blue-whale-sbc/bathy_sbc.tif\n")
