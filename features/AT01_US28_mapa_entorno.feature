# language: es

@AT01 @US28 @EP05 @funcional
Característica: Consultar el mapa de equipamiento urbano
  Como familia compradora
  Quiero consultar los servicios cercanos a un proyecto
  Para evaluar su acceso a servicios esenciales

  Antecedentes:
    Dado que el proyecto P001 tiene los siguientes servicios de prueba:
      | código | categoría   | nombre          | distancia_radial_m |
      | S01    | Salud       | Centro A        | 400                |
      | S02    | Educación   | Colegio B       | 500                |
      | S03    | Seguridad   | Comisaría C     | 900                |
      | S04    | Mercados    | Mercado D       | 1200               |
      | S05    | Áreas verdes| Parque E        | 1800               |

  Escenario: Abrir el mapa con el radio inicial
    Cuando abro la pestaña "Entorno" del proyecto P001
    Entonces el mapa muestra el proyecto en el centro
    Y el radio seleccionado es de 1000 metros
    Y muestra S01, S02 y S03 con íconos y colores por categoría

  Esquema del escenario: Actualizar servicios y contador al cambiar el radio
    Dado que el mapa de P001 está abierto
    Cuando selecciono un radio de <radio_m> metros
    Entonces aparecen los servicios <servicios>
    Y el contador total muestra <cantidad>

    Ejemplos:
      | radio_m | servicios                 | cantidad |
      | 500     | S01, S02                  | 2        |
      | 2000    | S01, S02, S03, S04, S05   | 5        |

  Escenario: Desactivar y volver a activar una capa
    Dado que el mapa usa un radio de 2000 metros
    Cuando desactivo la capa "Mercados"
    Entonces S04 se oculta y los otros servicios permanecen visibles
    Cuando vuelvo a activar la capa "Mercados"
    Entonces S04 vuelve a mostrarse

  Escenario: Consultar el detalle de un colegio
    Dado que S02 tiene gestión pública, distancia a pie de 650 metros y tiempo de 8 minutos
    Cuando selecciono el ícono de S02
    Entonces veo su nombre, gestión pública, distancia de 650 metros y tiempo a pie de 8 minutos
