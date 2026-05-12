library(rgbif)
library(sf)
library(dplyr)

# Bounding box for Santa Barbara Channel (lon: -120.5 to -118.8, lat: 33.85 to 34.5)
bbox_wkt <- "POLYGON((-120.5 33.85,-118.8 33.85,-118.8 34.5,-120.5 34.5,-120.5 33.85))"

# Look up GBIF backbone taxon key for blue whale
taxon_key <- name_backbone("Balaenoptera musculus")$usageKey

# Fetch up to 1000 georeferenced observations within the bounding box
obs <- occ_search(
  taxonKey   = taxon_key,
  geometry   = bbox_wkt,
  hasCoordinate = TRUE,
  limit      = 1000
)

obs_data <- obs$data
cat("Fetched", nrow(obs_data), "blue whale observations from GBIF\n")

# Convert to sf point layer (WGS 84), keeping only clean scalar columns
obs_sf <- obs_data |>
  filter(!is.na(decimalLongitude), !is.na(decimalLatitude)) |>
  select(key, scientificName, year, month, day, eventDate,
         basisOfRecord, occurrenceStatus, recordedBy,
         institutionCode, datasetName,
         coordinateUncertaintyInMeters,
         decimalLongitude, decimalLatitude) |>
  st_as_sf(coords = c("decimalLongitude", "decimalLatitude"), crs = 4326)

# Write shapefile (shapefile column names are truncated to 10 characters by the format)
st_write(obs_sf, "blue_whale_sbc.shp", delete_dsn = TRUE)
cat("Shapefile written to blue_whale_sbc.shp\n")
