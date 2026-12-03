# language: es

@AT13 @US44 @EP07 @no_funcional
Característica: Comprobar rendimiento y disponibilidad del comparador
  Como familia compradora
  Quiero consultar la comparación oportunamente
  Para continuar la evaluacion de viviendas

  Escenario: Generar la comparación bajo carga
    Dado el siguiente entorno de prueba:
      | parámetro             | valor |
      | Proyectos comparados  | 3     |
      | Usuarios concurrentes | 200   |
    Cuando ejecuto la prueba y mido hasta la visualizacion completa de cada comparación
    Entonces al menos el 95 por ciento de las comparaciones tarda menos de 3 segundos
    Y los datos de los tres proyectos se muestran completos

  Escenario: Comprobar disponibilidad mensual
    Dado que tengo los registros de disponibilidad de un mes completo
    Y solo excluyo mantenimientos programados avisados con al menos 48 horas de anticipación
    Cuando cálculo tiempo disponible dividido entre tiempo evaluable por 100
    Entonces la disponibilidad mensual es como mínimo 99.5 por ciento
    Y conservo los registros y las exclusiones utilizadas en el cálculo
