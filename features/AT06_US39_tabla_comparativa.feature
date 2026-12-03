# language: es

@AT06 @US39 @EP07 @funcional
Característica: Comparar proyectos lado a lado
  Como familia compradora
  Quiero consultar proyectos bajo los mismos criterios
  Para reconocer sus diferencias

  Esquema del escenario: Mostrar una columna por proyecto
    Dado que tengo <cantidad> proyectos seleccionados
    Cuando pulso "Ver comparación"
    Entonces veo <cantidad> columnas de proyectos con los mismos criterios
    Y veo los siguientes criterios:
      | criterio                      |
      | Precio desde                  |
      | Area desde                    |
      | Precio por m2                 |
      | Dormitorios                   |
      | Programa aplicable            |
      | Etapa                         |
      | Fecha de entrega              |
      | Servicios por tipo en 1 km     |

    Ejemplos:
      | cantidad |
      | 2        |
      | 3        |

  Escenario: Representar un dato faltante
    Dado que P002 no tiene fecha de entrega informada
    Cuando comparo P001 y P002
    Entonces la fecha de entrega de P002 muestra "No disponible"
    Y el orden de las filas se conserva

  Escenario: Mantener visibles los criterios en un celular
    Dado que veo una comparación desde un celular
    Cuando deslizo horizontalmente entre los proyectos
    Entonces la columna de criterios permanece fija
    Y puedo consultar las columnas de todos los proyectos seleccionados
