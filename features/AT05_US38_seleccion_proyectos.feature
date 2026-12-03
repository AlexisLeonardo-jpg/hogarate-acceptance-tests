# language: es

@AT05 @US38 @EP07 @funcional
Característica: Seleccionar proyectos para comparar
  Como familia compradora
  Quiero seleccionar hasta tres proyectos
  Para evaluar alternativas de vivienda juntas

  Escenario: Agregar proyectos desde resultados y ficha
    Dado que la barra de comparación está vacía
    Y están disponibles los siguientes proyectos de prueba:
      | código | nombre     | origen     |
      | P001   | Proyecto A | Resultados |
      | P002   | Proyecto B | Ficha      |
    Cuando agrego P001 desde los resultados
    Entonces el contador muestra "1 de 3"
    Cuando agrego P002 desde su ficha
    Entonces el contador muestra "2 de 3"
    Y el botón "Ver comparación" está habilitado

  Escenario: Impedir agregar un cuarto proyecto
    Dado que tengo P001, P002 y P003 seleccionados
    Cuando intento agregar P004
    Entonces la selección conserva P001, P002 y P003
    Y el contador muestra "3 de 3"
    Y veo "Puedes comparar hasta 3 proyectos. Quita uno para agregar otro"

  Esquema del escenario: Habilitar la comparación según la selección
    Dado que tengo <cantidad> proyectos seleccionados
    Cuando consulto la barra de comparación
    Entonces el botón "Ver comparación" está <estado>

    Ejemplos:
      | cantidad | estado        |
      | 0        | deshabilitado |
      | 1        | deshabilitado |
      | 2        | habilitado    |
      | 3        | habilitado    |

  Escenario: Explicar el mínimo de dos proyectos
    Dado que tengo un proyecto seleccionado
    Cuando consulto la barra de comparación
    Entonces veo "Agrega al menos 2 proyectos"

  Esquema del escenario: Retirar un proyecto
    Dado que tengo <inicial> proyectos seleccionados
    Cuando retiro uno mediante su botón "x"
    Entonces quedan <restantes> proyectos seleccionados
    Y el contador muestra "<contador>"
    Y el botón "Ver comparación" está <estado>

    Ejemplos:
      | inicial | restantes | contador | estado        |
      | 3       | 2         | 2 de 3   | habilitado    |
      | 2       | 1         | 1 de 3   | deshabilitado |
      | 1       | 0         | 0 de 3   | deshabilitado |
