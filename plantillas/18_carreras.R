# Capítulo 18. Carreras científicas y movilidad
# Investigación sobre la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24528120
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/ciencia-de-la-ciencia/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/carreras.csv")) download.file("https://pablosancheznunez.com/ciencia-de-la-ciencia/datos/carreras.csv", "datos/carreras.csv", mode = "wb")


# ----------------------------------------------------------------------
# 2. El aumento de las carreras cortas
# ----------------------------------------------------------------------
c <- read.csv("datos/carreras.csv")
c$duracion <- c$ultima_pub - c$primera_pub
head(c, 4)
# Solo cohortes con al menos 10 años de observación posible
cc <- c[c$primera_pub <= 2014, ]
cohorte <- cut(cc$primera_pub, c(1989, 1999, 2007, 2014), labels = c("1990-1999", "2000-2007", "2008-2014"))
round(100 * tapply(cc$duracion <= 5, cohorte, mean), 1)    # % de carreras de 5 años o menos


# ----------------------------------------------------------------------
# Ejercicio 18.1
# ----------------------------------------------------------------------
# (preparación del ejercicio)
c <- read.csv("datos/carreras.csv")
c$duracion <- c$ultima_pub - c$primera_pub

# EJERCICIO: completa los huecos ______
mean(c$duracion[c$primera_pub >= 1990 & c$primera_pub <= ______])


# ----------------------------------------------------------------------
# 3. Movilidad e impacto
# ----------------------------------------------------------------------
round(tapply(c$impacto_normalizado, c$movil, median), 2)
round(100 * tapply(c$duracion <= 5, c$movil, mean), 1)    # carreras cortas según movilidad


# ----------------------------------------------------------------------
# Ejercicio 18.2
# ----------------------------------------------------------------------
# (preparación del ejercicio)
c <- read.csv("datos/carreras.csv")
c$duracion <- c$ultima_pub - c$primera_pub

# EJERCICIO: completa los huecos ______
largas <- c[c$duracion > ______, ]
tapply(largas$impacto_normalizado, largas$movil, median)
