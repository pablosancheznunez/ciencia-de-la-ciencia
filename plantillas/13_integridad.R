# Capítulo 13. Integridad científica: fraude, retractaciones y fábricas de artículos
# Investigación sobre la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24528120
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/ciencia-de-la-ciencia/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.


# ----------------------------------------------------------------------
# Cuidado al interpretar las retractaciones
# ----------------------------------------------------------------------
# Motivos de 2047 retractaciones (recuentos aproximados a partir de los porcentajes de Fang et al., 2012)
motivos <- c("Fraude o sospecha" = 889, "Publicación duplicada" = 290,
             "Plagio" = 200, "Error honesto" = 436, "Otros o desconocido" = 232)
round(100 * motivos / sum(motivos), 1)
barplot(sort(motivos), horiz = TRUE, las = 1, col = "#2a78d6", border = NA,
        main = "Motivos de retractación", xlab = "Número de artículos", cex.names = 0.8)


# ----------------------------------------------------------------------
# Ejercicio 13.1
# ----------------------------------------------------------------------
# (preparación del ejercicio)
motivos <- c("Fraude o sospecha" = 889, "Publicación duplicada" = 290,
             "Plagio" = 200, "Error honesto" = 436, "Otros o desconocido" = 232)

# EJERCICIO: completa los huecos ______
mala <- motivos[c("Fraude o sospecha", "Publicación duplicada", "Plagio")]
100 * sum(mala) / ______
