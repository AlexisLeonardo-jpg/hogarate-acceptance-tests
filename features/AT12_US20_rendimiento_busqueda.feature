# language: es

@AT12 @US20 @EP03 @no_funcional
Característica: Comprobar el rendimiento de busqueda
  Como familia compradora
  Quiero obtener resultados y filtros rápidamente
  Para explorar proyectos sin esperas prolongadas

  Escenario: Medir respuesta de busqueda bajo carga
    Dado el siguiente entorno de prueba:
      | parámetro             | valor |
      | Proyectos en catalogo | 2000  |
      | Usuarios concurrentes | 200   |
    Cuando ejecuto la prueba de busqueda y filtrado y registro la latencia de cada consulta
    Entonces al menos el 95 por ciento de las respuestas tarda menos de 2 segundos
    Y conservo el registro de tiempos para comprobar el resultado

  Escenario: Cargar resultados progresivamente
    Dado que una busqueda devuelve 45 proyectos
    Cuando abro los resultados
    Entonces se muestran los primeros 20 proyectos
    Cuando me desplazo hasta el siguiente bloque
    Entonces se agregan 20 proyectos más
    Cuando me desplazo hasta el final
    Entonces se agregan los 5 proyectos restantes
    Y la interfaz permite continuar la interaccion durante las cargas
