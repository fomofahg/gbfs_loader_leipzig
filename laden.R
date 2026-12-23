library(gbfs)

url <- "https://gbfs.nextbike.net/maps/gbfs/v2/nextbike_le/gbfs.json"
bikes <- get_free_bike_status(url, output = "return")

dir.create("data", showWarnings = FALSE)
zeit <- format(Sys.time(), "%Y-%m-%d_%H-%M-%S", tz = "UTC")
saveRDS(bikes, file.path("data", paste0("free_bike_status_", zeit, ".rds")))
