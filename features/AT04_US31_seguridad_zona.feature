# language: es

@AT04 @US31 @EP05 @funcional
Característica: Consultar la seguridad de la zona
  Como familia compradora
  Quiero consultar indicadores oficiales de seguridad
  Para evaluar la zona con información identificable

  Escenario: Mostrar información oficial disponible
    Dado que la zona de P001 tiene la siguiente información oficial de prueba:
      | dato                  | valor                 |
      | Nivel                 | Medio                 |
      | Comisaría más cercana | Comisaría de prueba A |
      | Fuente                | Fuente oficial de prueba |
      | Actualizacion         | 2026-11-01            |
    Cuando abro la sección "Seguridad"
    Entonces veo el nivel, la comisaría, la fuente y la fecha registrados

  Escenario: Mostrar ausencia de datos oficiales
    Dado que no existen datos oficiales para la zona de P001
    Cuando abro la sección "Seguridad"
    Entonces veo "Sin información oficial para esta zona"
    Y el sistema no presenta un nivel de seguridad estimado
