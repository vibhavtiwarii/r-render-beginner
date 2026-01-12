library(plumber)

port <- as.numeric(Sys.getenv("PORT", "8000"))

pr <- plumb("api.R")
pr$run(host = "0.0.0.0", port = port)
