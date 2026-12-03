# language: es

@AT08 @US41 @EP07 @funcional
Característica: Ponderar criterios de viabilidad
  Como familia compradora
  Quiero asignar importancia a cada criterio
  Para comparar según mis prioridades

  Escenario: Calcular con prioridades personalizadas
    Dado que comparo P001 y P002 con datos completos
    Y establezco las siguientes prioridades:
      | criterio   | importancia |
      | Precio     | 5           |
      | Transporte | 4           |
      | Seguridad  | 5           |
      | Educación  | 2           |
      | Salud      | 1           |
    Cuando confirmo mis prioridades
    Entonces cada proyecto muestra un puntaje entre 0 y 100
    Y los puntajes coinciden con la regla de ponderación configurada
    Y el proyecto con mayor puntaje queda destacado

  Escenario: Usar prioridades por defecto
    Dado que no he ajustado mis prioridades
    Cuando abro la comparación
    Entonces se usa importancia 3 para los cinco criterios

  Escenario: Explicar el puntaje
    Dado que un proyecto tiene un puntaje calculado
    Cuando selecciono ese puntaje
    Entonces veo el aporte de precio, transporte, seguridad, educacion y salud
    Y la suma de los aportes coincide con el puntaje mostrado según el redondeo configurado
