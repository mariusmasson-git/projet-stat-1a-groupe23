library(aws.s3)

bucket_name <- "mariusmasson"
file_path <- "diffusion/projet/input/loto_201911.csv"

loto_raw <- aws.s3::s3read_using(
  FUN = read.csv2, # ou read.csv(..., sep = ";")
  object = file_path,
  bucket = bucket_name,
  opts = list("region" = "")
);

