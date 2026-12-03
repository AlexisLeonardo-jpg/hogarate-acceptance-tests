# language: es

@AT09 @US42 @EP07 @funcional
Característica: Guardar y retomar comparaciones
  Como familia compradora
  Quiero guardar una comparación
  Para retomarla después

  Escenario: Guardar una comparación con nombre
    Dado que he iniciado sesion y estoy comparando P001 y P002
    Cuando guardo la comparación con el nombre "Opciones de mi familia"
    Entonces aparece en "Mis comparaciones" con ese nombre y su fecha
    Y al abrirla recupero los proyectos seleccionados

  Escenario: Mostrar un precio actualizado
    Dado que guardé una comparación con P001 a 150000 soles
    Y su precio actual es de 155000 soles
    Cuando abro la comparación guardada
    Entonces veo el precio actual de 155000 soles
    Y veo la marca "Precio actualizado" y el precio anterior de 150000 soles

  Escenario: Informar que un proyecto fue pausado
    Dado que P002 pertenece a una comparación guardada
    Y la inmobiliaria ha pausado P002
    Cuando abro esa comparación
    Entonces la columna de P002 muestra "No disponible"
    Y la información de los otros proyectos sigue visible
