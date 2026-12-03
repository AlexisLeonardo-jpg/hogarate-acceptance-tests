# language: es

@AT14 @US32 @EP05 @no_funcional
Característica: Comprobar la eficiencia móvil del mapa
  Como familia compradora que usa datos móviles
  Quiero consultar el entorno con rapidez y consumo acotado
  Para evaluar la ubicacion desde el celular

  Escenario: Medir la carga del mapa desde un celular
    Dado el siguiente entorno de prueba:
      | parámetro     | valor |
      | Dispositivo   | Móvil |
      | Conexión      | 4G    |
      | Radio_metros  | 1000  |
    Cuando ejecuto la prueba y registro el tiempo hasta mostrar el mapa y sus servicios
    Entonces al menos el 95 por ciento de las cargas tarda menos de 3 segundos

  Escenario: Medir el tamaño de la respuesta de servicios
    Dado que consulto los servicios en un radio de 1000 metros
    Cuando recibo la respuesta comprimida del servidor
    Entonces su tamaño es como máximo 300 KB
    Y guardo la evidencia del tamaño transferido
