# Capítulo 17. Género y diversidad en la ciencia
# Investigación sobre la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24528120
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/ciencia-de-la-ciencia/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/autoria_genero.csv")) download.file("https://pablosancheznunez.com/ciencia-de-la-ciencia/datos/autoria_genero.csv", "datos/autoria_genero.csv", mode = "wb")


# ----------------------------------------------------------------------
# 2. Medir la participación por posición de autoría
# ----------------------------------------------------------------------
a <- read.csv("datos/autoria_genero.csv")
head(a, 4)
round(100 * prop.table(table(a$primera)), 1)

pct_mujer <- function(x) round(100 * mean(x[x != "desconocido"] == "mujer"), 1)
data.frame(primera = tapply(a$primera, a$campo, pct_mujer),
           ultima = tapply(a$ultima, a$campo, pct_mujer))


# ----------------------------------------------------------------------
# Ejercicio 17.1
# ----------------------------------------------------------------------
# (preparación del ejercicio)
a <- read.csv("datos/autoria_genero.csv")
pct_mujer <- function(x) round(100 * mean(x[x != "desconocido"] == "mujer"), 1)

# EJERCICIO: completa los huecos ______
pct_mujer(a$primera[a$anio >= ______])


# ----------------------------------------------------------------------
# Ejercicio 17.2
# ----------------------------------------------------------------------
# (preparación del ejercicio)
a <- read.csv("datos/autoria_genero.csv")

# EJERCICIO: completa los huecos ______
round(100 * mean(a$ultima == "______"), 1)
