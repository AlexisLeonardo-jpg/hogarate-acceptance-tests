# language: es

@AT02 @US29 @EP05 @funcional
Característica: Consultar el resumen de cercania a servicios
  Como familia compradora
  Quiero ver el servicio más cercano de cada tipo
  Para evaluar el entorno de un vistazo

  Escenario: Mostrar el establecimiento más cercano por categoría
    Dado que existen los siguientes servicios cercanos al proyecto P001:
      | tipo           | servicio | distancia_m | tiempo_pie_min |
      | Salud          | Centro A | 300         | 4              |
      | Salud          | Centro B | 700         | 9              |
      | Educación      | Colegio C| 450         | 6              |
      | Seguridad      | Comisaría D| 900       | 12             |
      | Abastecimiento | Mercado E| 600         | 8              |
      | Áreas verdes   | Parque F | 400         | 5              |
    Cuando abro el resumen de "Entorno"
    Entonces veo Centro A, Colegio C, Comisaría D, Mercado E y Parque F
    Y cada servicio muestra su distancia y tiempo a pie

  Esquema del escenario: Alertar cuando no hay una comisaría a menos de 2 km
    Dado que la comisaría más cercana está a <distancia_m> metros
    Cuando consulto el resumen de seguridad
    Entonces la alerta "No hay comisarías a menos de 2 km" está <estado>

    Ejemplos:
      | distancia_m | estado  |
      | 1999        | oculta  |
      | 2000        | visible |
      | 2300        | visible |
