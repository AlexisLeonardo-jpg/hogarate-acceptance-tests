# language: es

@AT11 @US51 @EP08 @no_funcional
Característica: Comprobar exactitud y aviso del simulador
  Como familia compradora
  Quiero obtener cálculos precisos con un aviso referencial
  Para comprender el alcance de la simulación

  # Datos sintéticos de referencia, no ofertas ni tasas vigentes.
  # Referencia equivalente a -PAGO(TEM; meses; capital; 0; 0).
  # TEM = (1 + TEA/100)^(1/12) - 1, sin seguros ni comisiones.
  Escenario: Comparar veinte casos con su cuota de referencia
    Dado el siguiente conjunto de referencias para cuotas mensuales:
      | caso | capital_soles | tea_porcentaje | meses | cuota_referencia_soles |
      | C01 | 50000 | 0 | 120 | 416.67 |
      | C02 | 80000 | 0 | 240 | 333.33 |
      | C03 | 110000 | 9 | 240 | 964.99 |
      | C04 | 110000 | 9 | 180 | 1092.83 |
      | C05 | 110000 | 9 | 300 | 896.81 |
      | C06 | 60000 | 6 | 120 | 661.34 |
      | C07 | 60000 | 6 | 180 | 501.18 |
      | C08 | 60000 | 6 | 240 | 424.38 |
      | C09 | 80000 | 7 | 120 | 920.03 |
      | C10 | 80000 | 7 | 180 | 709.48 |
      | C11 | 80000 | 7 | 240 | 609.96 |
      | C12 | 100000 | 8 | 180 | 939.61 |
      | C13 | 100000 | 8 | 240 | 819.15 |
      | C14 | 100000 | 8 | 300 | 753.42 |
      | C15 | 120000 | 10 | 180 | 1258.07 |
      | C16 | 120000 | 10 | 240 | 1123.97 |
      | C17 | 150000 | 12 | 120 | 2099.21 |
      | C18 | 150000 | 12 | 240 | 1587.94 |
      | C19 | 200000 | 9 | 240 | 1754.53 |
      | C20 | 200000 | 9 | 300 | 1630.56 |
    Cuando ejecuto los veinte casos en el simulador con los mismos parámetros
    Entonces la diferencia absoluta con cada cuota de referencia es como máximo 0.01 soles
    Y los veinte casos cumplen esa tolerancia

  Escenario: Mostrar el aviso en cada resultado
    Dado que he obtenido cualquier resultado de simulación
    Cuando consulto su cuota mensual
    Entonces veo "Simulación referencial. No constituye una oferta de crédito; la evaluación final corresponde a la entidad financiera"
    Y se encuentra visible junto al resultado
