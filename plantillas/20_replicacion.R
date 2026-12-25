# Capítulo 20. Diseñar y evaluar estudios de replicación
# Investigación sobre la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24528120
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/ciencia-de-la-ciencia/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/replicaciones.csv")) download.file("https://pablosancheznunez.com/ciencia-de-la-ciencia/datos/replicaciones.csv", "datos/replicaciones.csv", mode = "wb")


# ----------------------------------------------------------------------
# 3. ¿Ha tenido éxito? Varios criterios
# ----------------------------------------------------------------------
r <- read.csv("datos/replicaciones.csv")
ee <- function(d, n) sqrt(2 / n + d^2 / (4 * n))      # error típico aproximado de d
r$ee_rep <- ee(r$d_replica, r$n_replica)
r$sig_rep <- r$d_replica / r$ee_rep > 1.96
r$li <- r$d_replica - 1.96 * r$ee_rep; r$ls <- r$d_replica + 1.96 * r$ee_rep
head(r[, c("estudio", "d_original", "d_replica", "sig_rep")])
round(c(media_original = mean(r$d_original), media_replica = mean(r$d_replica)), 2)

# 1. La réplica es significativa en la misma dirección
c1 <- sum(r$sig_rep)
# 2. El intervalo de la réplica contiene el efecto original
c2 <- sum(r$d_original >= r$li & r$d_original <= r$ls)
# 3. Pequeños telescopios: ¿descarta la réplica un efecto que el original apenas podía detectar?
d33 <- sapply(r$n_original, function(n) uniroot(function(d) power.t.test(n = n, delta = d)$power - 1/3, c(0.01, 3))$root)
c3 <- sum(r$ls < d33)            # la réplica descarta d33: el original no era informativo
c(significativas = c1, contienen_original = c2, descartan_d33 = c3)


# ----------------------------------------------------------------------
# Ejercicio 20.1
# ----------------------------------------------------------------------
# (preparación del ejercicio)
r <- read.csv("datos/replicaciones.csv")

# EJERCICIO: completa los huecos ______
median(r$d_replica / r$______)


# ----------------------------------------------------------------------
# Ejercicio 20.2
# ----------------------------------------------------------------------
# EJERCICIO: completa los huecos ______
ceiling(power.t.test(delta = ______, power = 0.9)$n)
