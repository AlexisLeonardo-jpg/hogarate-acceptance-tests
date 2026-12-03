# language: es

@AT10 @US43 @EP07 @funcional
Característica: Descargar o compartir la comparación
  Como familia compradora
  Quiero obtener una copia o un enlace compartido
  Para revisar mis alternativas con mi familia

  Escenario: Descargar un PDF con información identificable
    Dado que estoy viendo una comparación de P001 y P002
    Cuando pulso "Descargar PDF"
    Entonces recibo un PDF legible con la tabla comparativa
    Y el documento contiene los siguientes elementos:
      | elemento           |
      | Proyectos comparados |
      | Fecha de generación  |
      | Fuentes de los datos |

  Escenario: Compartir un enlace de solo lectura por WhatsApp
    Dado que estoy viendo una comparación
    Cuando elijo "Compartir" mediante WhatsApp y envio el mensaje
    Entonces el destinatario recibe un enlace a la comparación
    Y al abrirlo puede leerla sin modificar la comparación original

  Escenario: Respetar la vigencia del enlace
    Dado que se generó un enlace con vigencia de 30 días
    Cuando se consulta antes del vencimiento
    Entonces se muestra la comparación de solo lectura
    Cuando se consulta después del vencimiento
    Entonces la comparación ya no queda accesible mediante ese enlace
