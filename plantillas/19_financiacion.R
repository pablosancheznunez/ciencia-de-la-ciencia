# Capítulo 19. La ciencia de la financiación
# Investigación sobre la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24528120
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/ciencia-de-la-ciencia/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/evaluaciones.csv")) download.file("https://pablosancheznunez.com/ciencia-de-la-ciencia/datos/evaluaciones.csv", "datos/evaluaciones.csv", mode = "wb")
if (!file.exists("datos/proyectos.csv")) download.file("https://pablosancheznunez.com/ciencia-de-la-ciencia/datos/proyectos.csv", "datos/proyectos.csv", mode = "wb")


# ----------------------------------------------------------------------
# 1. ¿Más dinero, mejor ciencia?
# ----------------------------------------------------------------------
f <- read.csv("datos/proyectos.csv")
m <- lm(log(publicaciones + 1) ~ log(financiacion_keur), data = f)
round(coef(m), 2)

f$pubs_por_100k <- 100 * f$publicaciones / f$financiacion_keur
cuartil <- cut(f$financiacion_keur, quantile(f$financiacion_keur, 0:4 / 4), include.lowest = TRUE,
               labels = c("Q1 (menos)", "Q2", "Q3", "Q4 (más)"))
round(tapply(f$pubs_por_100k, cuartil, median), 1)
plot(log(f$financiacion_keur), log(f$publicaciones + 1), pch = 19, col = "#2a78d680",
     xlab = "log(financiación, miles de euros)", ylab = "log(publicaciones + 1)")
abline(m, col = "#eb6834", lwd = 2)


# ----------------------------------------------------------------------
# Ejercicio 19.1
# ----------------------------------------------------------------------
# (preparación del ejercicio)
f <- read.csv("datos/proyectos.csv")
b <- coef(lm(log(publicaciones + 1) ~ log(financiacion_keur), data = f))[2]

# EJERCICIO: completa los huecos ______
4^______


# ----------------------------------------------------------------------
# 2. ¿Están de acuerdo los evaluadores?
# ----------------------------------------------------------------------
e <- read.csv("datos/evaluaciones.csv")
round(cor(e[, 2:4]), 2)

mejores <- function(x, k = 12) rank(-x, ties.method = "first") <= k
sum(mejores(e$revisor1) & mejores(e$revisor2))


# ----------------------------------------------------------------------
# Ejercicio 19.2
# ----------------------------------------------------------------------
# (preparación del ejercicio)
e <- read.csv("datos/evaluaciones.csv")
mejores <- function(x, k = 12) rank(-x, ties.method = "first") <= k

# EJERCICIO: completa los huecos ______
media <- ______(e[, 2:4])
sum(mejores(media) & mejores(e$revisor1))
