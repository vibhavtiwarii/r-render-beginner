library(plumber)

#* Add two vectors
#* @post /sum
#* @param v1
#* @param v2
function(v1, v2) {
  v1 <- as.numeric(strsplit(v1, ",")[[1]])
  v2 <- as.numeric(strsplit(v2, ",")[[1]])

  if (length(v1) != length(v2)) {
    return(list(error = "Vectors must be same length"))
  }

  list(result = v1 + v2)
}
