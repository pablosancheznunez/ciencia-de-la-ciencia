# Capítulo 16. Altmetría e impacto social de la investigación
# Investigación sobre la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24528120
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/ciencia-de-la-ciencia/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/altmetria.csv")) download.file("https://pablosancheznunez.com/ciencia-de-la-ciencia/datos/altmetria.csv", "datos/altmetria.csv", mode = "wb")


# ----------------------------------------------------------------------
# 2. Los datos: muchos ceros y unos pocos gigantes
# ----------------------------------------------------------------------
a <- read.csv("datos/altmetria.csv")
fuentes <- c("citas", "lectores_mendeley", "menciones_redes", "noticias", "documentos_politicas")
data.frame(media = round(colMeans(a[fuentes]), 1),
           mediana = sapply(a[fuentes], median),
           pct_ceros = round(100 * colMeans(a[fuentes] == 0)))

o <- order(a$menciones_redes, decreasing = TRUE)
a[o[1:5], c("id", "citas", "menciones_redes")]
round(100 * sum(a$menciones_redes[o[1:5]]) / sum(a$menciones_redes))


# ----------------------------------------------------------------------
# 3. ¿Se parecen a las citas?
# ----------------------------------------------------------------------
round(cor(a[fuentes], method = "spearman")["citas", ], 2)

op <- par(mfrow = c(1, 2), mar = c(4, 4, 2, 1))
plot(log1p(a$lectores_mendeley), log1p(a$citas), pch = 19, col = "#2a78d680",
     xlab = "log(1 + lectores)", ylab = "log(1 + citas)", main = "Lectores y citas")
plot(log1p(a$menciones_redes), log1p(a$citas), pch = 19, col = "#eb683480",
     xlab = "log(1 + menciones en redes)", ylab = "log(1 + citas)", main = "Redes y citas")
par(op)


# ----------------------------------------------------------------------
# Ejercicio 16.1 · Correlación de rangos
# ----------------------------------------------------------------------
# (preparación del ejercicio)
a <- read.csv("datos/altmetria.csv")

# EJERCICIO: completa los huecos ______
cor(a$citas, a$lectores_mendeley, method = "______")


# ----------------------------------------------------------------------
# Ejercicio 16.2 · Artículos con impacto en políticas
# ----------------------------------------------------------------------
# (preparación del ejercicio)
a <- read.csv("datos/altmetria.csv")

# EJERCICIO: completa los huecos ______
100 * mean(a$documentos_politicas ______ 0)
