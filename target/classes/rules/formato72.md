Plan de Implementación: Reglas de Validación - Formato 72
Este documento detalla la estructura y lógica para completar las validaciones del Formato 72, desde el campo CV_INSUMOS_VARIOS hasta el final, basándose en el archivo de variables y el patrón de código existente.

1. Contexto Técnico
Lenguaje: Drools (DRL)

Funciones Utilizadas: isNotEmpty(), isInteger(), isNegative(), validarLongitud().

Estructura de Reglas: Se utiliza salience para el orden de ejecución

2. Definición de Variables y Reglas
A continuación, el bloque de código para los campos restantes siguiendo el patrón solicitado:

// ============================================================================
// CAMPO 3: CV_INSUMOS_VARIOS
// ============================================================================

// Regla: CV_INSUMOS_VARIOS tipo entero
rule "Validar CV_INSUMOS_VARIOS tipo entero"
    salience 100
    activation-group "CV_INSUMOS_VARIOS"
when
    $rule: Rule( $data : data.get("CV_INSUMOS_VARIOS"), isNotEmpty($data), !isInteger($data), !isNegative($data) )
then
    $rule.put( "CV_INSUMOS_VARIOS", "Error en Estructura. Inconsistencia en el campo CV_INSUMOS_VARIOS con el valor: '" + $data.toString() + "', el campo debe ser numérico entero, pero contiene un valor inválido. Por favor revisar el lineamiento y validar la línea: ." );
end

// Regla: CV_INSUMOS_VARIOS valor positivo
rule "Validar CV_INSUMOS_VARIOS valor positivo"
    salience 80
    activation-group "CV_INSUMOS_VARIOS"
when
    $rule: Rule( $data : data.get("CV_INSUMOS_VARIOS"), isNotEmpty($data), isNegative($data) )
then
    $rule.put( "CV_INSUMOS_VARIOS", "Error en Estructura. Inconsistencia en el campo CV_INSUMOS_VARIOS con el valor: '" + $data.toString() + "', el campo acepta valores númericos positivos o iguales a 0, por favor validar la línea: ." );
end

// Regla: CV_INSUMOS_VARIOS longitud
rule "Validar CV_INSUMOS_VARIOS longitud"
    salience 70
    activation-group "CV_INSUMOS_VARIOS"
when
    $rule: Rule( $data : data.get("CV_INSUMOS_VARIOS"), isNotEmpty($data), isInteger($data), !validarLongitud($data, 1, 20) )
then
    $rule.put( "CV_INSUMOS_VARIOS", "Error en Estructura. Inconsistencia en el campo CV_INSUMOS_VARIOS con el valor: '" + $data.toString() + "', tiene una longitud fuera del rango. Por favor revisar el lineamiento de cargue y validar la línea: ." );
end

// Regla: CV_INSUMOS_VARIOS válido
rule "Validar CV_INSUMOS_VARIOS correcto"
    salience 60
    activation-group "CV_INSUMOS_VARIOS"
when
    $rule: Rule( $data : data.get("CV_INSUMOS_VARIOS"), isNotEmpty($data), isInteger($data), !isNegative($data), validarLongitud($data, 1, 20) )
then
    $rule.put("CV_INSUMOS_VARIOS_estado", "ok");
end


3. Matriz de Variables a Implementar
No.,Campo Estructura,Obligatorio,Tipo,Longitud
4,CV_MANTENIMIENTOS,No,Numérico Entero,20
5,CV_TOTALES_NCOMBUS,No,Numérico Entero,20
6,MANT_ELECTRICOS,No,Numérico Entero,20
7,MANT_MECANICOS,No,Numérico Entero,20
8,MANT_ESTRUCTURAS,No,Numérico Entero,20
9,MANT_GENERALES,No,Numérico Entero,20
10,CF_NOMINA,No,Numérico Entero,20
11,CF_ADMINISTRATIVOS,No,Numérico Entero,20
12,CF_SEGUROS,No,Numérico Entero,20
13,CF_IMPUESTOS,No,Numérico Entero,20
14,CF_MISELANEOS,No,Numérico Entero,20
15,COSTOS_TOTALES_OPE,No,Numérico Entero,20

4. Guía de Acción Agéntica (Prompt para completar)
Para que el agente termine el código, puedes usar este comando:

"Basándote en el patrón del campo CV_INSUMOS_VARIOS, genera los bloques de reglas para todos los campos de la tabla anterior (del 4 al 15) usando las funciones como en el ejemplo. Asegúrate de mantener el salience único para cada campo. Todos son campos numéricos enteros de longitud 20 y NO son obligatorios."