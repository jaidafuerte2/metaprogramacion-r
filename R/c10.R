
# ============================================================
# PROGRAMACIÓN Y METAPROGRAMACIÓN EN R
# Capítulo 10 — Manipular código
# Etapa 1 — Prototipo experimental
# ============================================================


# ------------------------------------------------------------
# 1. EL PROBLEMA: CAPTURAR UNA EXPRESIÓN
# ------------------------------------------------------------

expr <- quote(mean(Sales))

expr

typeof(expr)

class(expr)

str(expr)


# ------------------------------------------------------------
# 2. INSPECCIONAR LOS COMPONENTES DE UNA EXPRESIÓN
# ------------------------------------------------------------

as.list(expr)

expr_lista <- as.list(expr)

expr_lista[[1]]

expr_lista[[2]]

typeof(expr_lista[[1]])

typeof(expr_lista[[2]])


# ------------------------------------------------------------
# 3. MODIFICAR UNA EXPRESIÓN
# ------------------------------------------------------------

expr <- quote(mean(Sales))

expr_lista <- as.list(expr)

expr_lista[[2]] <- as.name("Profit")

expr_nueva <- as.call(expr_lista)

expr_nueva

typeof(expr_nueva)

class(expr_nueva)

str(expr_nueva)

# Comprobar que la expresión original sigue intacta

expr


# ------------------------------------------------------------
# 4. CONSTRUIR EXPRESIONES AUTOMÁTICAMENTE
# ------------------------------------------------------------

crear_media <- function(variable) {
  
  expr <- quote(mean(Sales))
  
  partes <- as.list(expr)
  
  partes[[2]] <- as.name(variable)
  
  as.call(partes)
  
}

crear_media("Sales")

crear_media("Profit")

crear_media("Quantity")

crear_media("Discount")


# ------------------------------------------------------------
# 5. UNA FUNCIÓN MÁS FLEXIBLE
# ------------------------------------------------------------

crear_resumen <- function(funcion, variable) {
  
  expr <- call(
    funcion,
    as.name(variable)
  )
  
  expr
  
}

crear_resumen("mean", "Sales")

crear_resumen("sum", "Sales")

crear_resumen("mean", "Profit")

crear_resumen("sum", "Quantity")


# ------------------------------------------------------------
# 6. EXPRESIONES ANIDADAS
# ------------------------------------------------------------

expr <- quote(mean(log(Sales)))

as.list(expr)

partes <- as.list(expr)

partes[[1]]

partes[[2]]

as.list(partes[[2]])


# ------------------------------------------------------------
# 7. OTRA EXPRESIÓN: OPERADORES
# ------------------------------------------------------------

expr <- quote(Sales + Profit * 2)

partes <- as.list(expr)

partes

partes[[1]]

partes[[2]]

partes[[3]]

as.list(partes[[3]])


# ------------------------------------------------------------
# 8. INTRODUCCIÓN A substitute()
# ------------------------------------------------------------

substitute(mean(x))

substitute(
  mean(x),
  list(x = as.name("Sales"))
)


# ------------------------------------------------------------
# 9. CONSTRUIR crear_media() CON substitute()
# ------------------------------------------------------------

crear_media <- function(variable) {
  
  substitute(
    mean(x),
    list(x = as.name(variable))
  )
  
}

crear_media("Sales")

crear_media("Profit")

crear_media("Quantity")


# ------------------------------------------------------------
# 10. CONEXIÓN CON RACKET
# ------------------------------------------------------------

# Capturar una expresión

expr <- quote(10 + 20)

expr

# Examinar sus componentes

as.list(expr)

# Acceder individualmente

partes <- as.list(expr)

partes[[1]]

partes[[2]]

partes[[3]]


# ------------------------------------------------------------
# 11. BUSINESS ANALYTICS
# ------------------------------------------------------------

# IMPORTANTE:
# Sustituir 'datos' por el nombre real del objeto
# que contiene Superstore Sales, si es diferente.

# Variables que queremos analizar

variables <- c(
  "Sales",
  "Profit",
  "Quantity",
  "Discount"
)

# Construir expresiones

expresiones <- lapply(
  variables,
  crear_media
)

names(expresiones) <- variables

expresiones

# Evaluar las expresiones sobre el dataset

resultados <- lapply(
  expresiones,
  eval,
  envir = datos
)

# Organizar los resultados

data.frame(
  variable = names(resultados),
  promedio = unlist(resultados)
)


# ------------------------------------------------------------
# 12. EJERCICIO 1 — INSPECCIONAR UNA EXPRESIÓN
# ------------------------------------------------------------

expr <- quote(sum(Sales))

# Tu trabajo:
# 1. Convertir expr en una lista.
# 2. Consultar el primer componente.
# 3. Consultar el segundo componente.
# 4. Comprobar el tipo de ambos componentes.

# Escribe aquí tu solución:


# ------------------------------------------------------------
# 13. EJERCICIO 2 — MODIFICAR UNA LLAMADA
# ------------------------------------------------------------

expr <- quote(mean(Sales))

# Objetivo:
# Obtener mean(Profit) utilizando:
# as.list(), [[ ]], as.name() y as.call().

# Escribe aquí tu solución:


# ------------------------------------------------------------
# 14. EJERCICIO 3 — CONSTRUIR EXPRESIONES
# ------------------------------------------------------------

# Objetivo:
# Crear una función llamada crear_suma()
# que reciba el nombre de una variable
# y produzca una expresión sum(variable).

# Escribe aquí tu solución:


# Comprobar después:

# crear_suma("Sales")
# crear_suma("Profit")
# crear_suma("Quantity")


# ------------------------------------------------------------
# 15. EJERCICIO 4 — EXPERIMENTAR CON substitute()
# ------------------------------------------------------------

substitute(
  mean(x),
  list(x = as.name("Profit"))
)

# Objetivo:
# Modificar el código para producir sum(Quantity).

# Escribe aquí tu solución:


# ------------------------------------------------------------
# 16. EJERCICIO 5 — APLICACIÓN ANALÍTICA
# ------------------------------------------------------------

# Objetivo:
# 1. Construir una expresión para mean(Sales).
# 2. Construir una expresión para mean(Profit).
# 3. Evaluar ambas utilizando eval() y datos.
# 4. Comparar con los cálculos directos.

# Referencia:

mean(datos$Sales)

mean(datos$Profit)

# Escribe aquí tu solución:


# ============================================================
# FIN DEL CAPÍTULO 10 — ETAPA 1
# ============================================================
