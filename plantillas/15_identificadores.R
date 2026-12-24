# Capítulo 15. Identificadores persistentes e infraestructuras abiertas
# Investigación sobre la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24528120
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/ciencia-de-la-ciencia/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/metadatos.csv")) download.file("https://pablosancheznunez.com/ciencia-de-la-ciencia/datos/metadatos.csv", "datos/metadatos.csv", mode = "wb")


# ----------------------------------------------------------------------
# 2. Validar un ORCID: el dígito de control
# ----------------------------------------------------------------------
digito_orcid <- function(base15) {
  total <- 0
  for (d in as.integer(strsplit(base15, "")[[1]])) total <- (total + d) * 2
  r <- (12 - total %% 11) %% 11
  if (r == 10) "X" else as.character(r)
}
valida_orcid <- function(orcid) {
  limpio <- gsub("[^0-9X]", "", toupper(sub("^https?://orcid.org/", "", orcid)))
  nchar(limpio) == 16 && digito_orcid(substr(limpio, 1, 15)) == substr(limpio, 16, 16)
}
c(valida_orcid("0000-0002-1825-0097"),           # ejemplo oficial de ORCID
  valida_orcid("https://orcid.org/0000-0001-7845-9506"),
  valida_orcid("0000-0001-7845-9560"))            # dos dígitos intercambiados


# ----------------------------------------------------------------------
# Ejercicio 15.1 · El dígito de control
# ----------------------------------------------------------------------
# (preparación del ejercicio)
digito_orcid <- function(base15) {
  total <- 0
  for (d in as.integer(strsplit(base15, "")[[1]])) total <- (total + d) * 2
  r <- (12 - total %% 11) %% 11
  if (r == 10) "X" else as.character(r)
}

# EJERCICIO: completa los huecos ______
digito_orcid("______")


# ----------------------------------------------------------------------
# Ejercicio 15.2 · ¿Cuántos DOI distintos?
# ----------------------------------------------------------------------
# (preparación del ejercicio)
dois <- c("https://doi.org/10.1126/SCIENCE.AAC4716", "doi:10.1126/science.aac4716",
          "http://dx.doi.org/10.1126/science.aac4716", " 10.1126/science.aac4716 ",
          "10.1162/qss_a_00022")

# EJERCICIO: completa los huecos ______
norm <- tolower(trimws(dois))
norm <- sub("^(https?://(dx\\.)?doi\\.org/|doi:)", "", norm)
length(______(norm))


# ----------------------------------------------------------------------
# 4. La calidad de los metadatos
# ----------------------------------------------------------------------
m <- read.csv("datos/metadatos.csv")
elementos <- c("resumen", "orcid", "ror", "financiador", "licencia", "referencias")
porc <- aggregate(m[elementos], by = list(editor = m$tipo_editor), FUN = function(x) round(100 * mean(x)))
porc                                   # % de registros con cada elemento

m$completitud <- rowMeans(m[elementos])
round(100 * tapply(m$completitud, m$tipo_editor, mean))


# ----------------------------------------------------------------------
# Ejercicio 15.3 · El elemento más ausente
# ----------------------------------------------------------------------
# (preparación del ejercicio)
m <- read.csv("datos/metadatos.csv")
elementos <- c("resumen", "orcid", "ror", "financiador", "licencia", "referencias")

# EJERCICIO: completa los huecos ______
p <- colMeans(m[elementos])
names(p)[which.______(p)]
