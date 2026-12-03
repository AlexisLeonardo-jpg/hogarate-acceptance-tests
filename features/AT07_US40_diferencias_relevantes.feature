# language: es

@AT07 @US40 @EP07 @funcional
Característica: Resaltar diferencias relevantes
  Como familia compradora
  Quiero identificar los mejores valores de cada criterio
  Para reconocer ventajas y desventajas

  Escenario: Resaltar el mejor valor según el criterio
    Dado que comparo los siguientes valores de prueba:
      | proyecto | precio_m2_soles | servicios_en_1km |
      | P001     | 1800            | 12               |
      | P002     | 2000            | 18               |
    Cuando se muestra la tabla comparativa
    Entonces el precio por m2 de P001 aparece resaltado en verde
    Y la cantidad de servicios de P002 aparece resaltada en verde

  Esquema del escenario: Aplicar el umbral de precio relevante
    Dado que P002 cuesta 2000 soles por m2
    Y P001 cuesta <precio_p001> soles por m2
    Cuando comparo los dos proyectos
    Entonces el mensaje de precio al menos 10 por ciento menor está <estado>
    Y si aparece informa una diferencia de <diferencia_soles> soles por m2

    Ejemplos:
      | precio_p001 | diferencia_soles | estado  |
      | 1801        | 199              | oculto  |
      | 1800        | 200              | visible |
      | 1799        | 201              | visible |

  Escenario: Mostrar solo diferencias y restaurar la tabla
    Dado que P001 y P002 tienen igual número de dormitorios y distinto precio
    Cuando activo "Mostrar solo diferencias"
    Entonces la fila de dormitorios se oculta y la de precio permanece
    Cuando desactivo "Mostrar solo diferencias"
    Entonces ambas filas vuelven a mostrarse
