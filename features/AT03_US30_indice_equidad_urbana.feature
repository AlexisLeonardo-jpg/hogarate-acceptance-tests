# language: es

@AT03 @US30 @EP05 @funcional
Característica: Consultar el Índice de Equidad Urbana
  Como familia compradora
  Quiero comprender el índice y su desglose
  Para comparar la calidad del entorno

  Esquema del escenario: Mostrar el nivel correspondiente al índice
    Dado que el cálculo configurado produce un IEU de <valor> para P001
    Cuando abro la pestaña "Entorno"
    Entonces veo el valor <valor> y el nivel <nivel>

    Ejemplos:
      | valor | nivel |
      | 0     | Bajo  |
      | 39    | Bajo  |
      | 40    | Medio |
      | 69    | Medio |
      | 70    | Alto  |
      | 100   | Alto  |

  Escenario: Mostrar el desglose y la explicación del cálculo
    Dado que P001 tiene datos suficientes en las siguientes dimensiones:
      | dimensión       |
      | Transporte      |
      | Salud           |
      | Educación       |
      | Seguridad       |
      | Abastecimiento  |
      | Áreas verdes    |
    Cuando consulto su IEU y abro "Cómo se calcula"
    Entonces veo el puntaje de cada dimensión y los pesos configurados
    Y veo las fuentes y la fecha de actualización

  Escenario: Identificar información parcial
    Dado que la dimensión "Salud" no tiene datos suficientes
    Cuando consulto el IEU
    Entonces esa dimensión muestra "Dato no disponible"
    Y el índice aparece marcado como "Parcial"

  Escenario: Incluir el índice en la comparación
    Dado que comparo P001 y P002 con IEU disponible
    Cuando abro la tabla comparativa
    Entonces veo la fila "Índice de Equidad Urbana" con el valor y el nivel de cada proyecto
