Prompt Planning: Auditoría de Reglas de Negocio - Formato 70
Contexto del Sistema
Se dispone de una API de validación que procesa el "Formato 70: Costos de Generación". El sistema recibe un JSON, aplica reglas en Drools y devuelve un mapa de resultados.

Problema a resolver: Detectar si las reglas se solapan (overlap), se sobrescriben (una borra el mensaje de la otra) o si la lógica de tipos (Integer vs Positivo) es inconsistente.

Especificaciones del Payload
La API recibe un objeto con la siguiente estructura:
{
  "data": {
    "CODIGO_SIC": "",
    "ENERGIA_GENERADA": "1000000",
    "CV_INSUMOS_VARIOS": "500000",
    "CV_MANTENIMIENTOS": "500000",
    "CV_TOTALES_NCOMBUS": "500000",
    "MANT_ELECTRICOS": "500000",
    "MANT_MECANICOS": "500000",
    "MANT_ESTRUCTURAS": "500000",
    "MANT_GENERALES": "500000",
    "CF_NOMINA": "500000",
    "CF_ADMINISTRATIVOS": "500000",
    "CF_SEGUROS": "500000",
    "CF_IMPUESTOS": "500000",
    "CF_MISELANEOS": "500000",
    "COSTOS_TOTALES_OPE": "500000"
  },
  "lineNumber": 2,
  "fileName": "CostosGeneracion_500_72_112025.csv",
  "rules": ["formato-72"],
  "formato": "72",
  "total_records": 1
}

Diccionario de Validaciones a Testear

Campo,Tipo,Longitud,¿Obligatorio?,Validaciones Específicas
CODIGO_SIC,Alfanumérico,4,SÍ,Sin caracteres especiales ni espacios.
ENERGIA_GENERADA,Entero,20,SÍ,Debe ser ≥ 0.
CAMPOS 3 al 15,Entero,20,NO,Deben ser ≥ 0.


Nota: Los campos del 3 al 15 incluyen: CV_INSUMOS_VARIOS, CV_MANTENIMIENTOS, CV_TOTALES_NCOMBUS, MANT_ELECTRICOS, MANT_MECANICOS, MANT_ESTRUCTURAS, MANT_GENERALES, CF_NOMINA, CF_ADMINISTRATIVOS, CF_SEGUROS, CF_IMPUESTOS, CF_MISELANEOS, COSTOS_TOTALES_OPE.

Fase 3: Informe de Hallazgos Potenciales
Después de generar los curl, analiza la lógica de las reglas proporcionadas y responde:

¿Hay redundancias? (Reglas que hacen lo mismo).

¿Hay colisiones de Salience? (Reglas con la misma prioridad que afectan al mismo campo).

¿Hay inconsistencias de Mensajes? (Campos que deberían decir "Vacío" pero dicen "Inválido").
