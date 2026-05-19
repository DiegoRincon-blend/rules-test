import os

fields_no = [
    "INSTALACIONES_COMBUSTIBLE",
    "CP_INSTRUM_CONTROL",
    "CP_TRAT_AGUA",
    "CP_SUMIN_MONTAJE",
    "CP_FLETES_SEGUROS",
    "CP_OBRAS_MONTAJES",
    "CP_INTERCONEXION_ELECTRICA",
    "CP_TERRENOS_LICENCIAMIENTOS",
    "CP_ADECUACIONES",
    "CP_RETIRO_ACTIVOS",
    "OTROS_COSTOS",
    "COSTOS_TOTALES"
]

fields_si = [
    "COSTOS_TOTALES_MW",
    "DEPRECIACION_ACUM",
    "DETERIORO_ACUM"
]

out = "\n"

for f in fields_no:
    out += f"""// ============================================================================
// CAMPO: {f}
// ============================================================================

// Regla: {f} tipo entero
rule "Validar {f} tipo entero"
    salience 100
when
    $rule: Rule( $data : data.get("{f}"), isNotEmpty($data), !isInteger($data), !isNegative($data) )
then
    $rule.put( "{f}", "Error en Estructura. Inconsistencia en el campo {f} con el valor: '" + $data.toString() + "', el campo debe ser numérico entero, pero contiene un valor inválido. Por favor revisar el lineamiento y validar la línea: ." );
end

// Regla: {f} valor positivo
rule "Validar {f} valor positivo"
    salience 80
when
    $rule: Rule( $data : data.get("{f}"), isNotEmpty($data), isNegative($data) )
then
    $rule.put( "{f}", "Error en Estructura. Inconsistencia en el campo {f} con el valor: '" + $data.toString() + "', el campo acepta valores númericos positivos o iguales a 0, por favor validar la línea: ." );
end

// Regla: {f} longitud
rule "Validar {f} longitud"
    salience 70
when
    $rule: Rule( $data : data.get("{f}"), isNotEmpty($data), isInteger($data), !validarLongitud($data, 1, 20) )
then
    $rule.put( "{f}", "Error en Estructura. Inconsistencia en el campo {f} con el valor: '" + $data.toString() + "', tiene una longitud fuera del rango. Por favor revisar el lineamiento de cargue y validar la línea: ." );
end

// Regla: {f} válido
rule "Validar {f} correcto"
    salience 60
when
    $rule: Rule( $data : data.get("{f}"), isNotEmpty($data), isInteger($data), !isNegative($data), validarLongitud($data, 1, 20) )
then
    $rule.put("{f}_estado", "ok");
end

"""

for f in fields_si:
    out += f"""// ============================================================================
// CAMPO: {f}
// ============================================================================

// Regla: {f} obligatorio
rule "Validar {f} requerido"
    salience 110
when
    $rule: Rule( $data : data.get("{f}"), !isNotEmpty($data) )
then
    $rule.put( "{f}", "Error en Estructura. Inconsistencia en el campo {f} el campo está vacío. Por favor revisar el lineamiento y validar la línea: ." );
end

// Regla: {f} tipo entero
rule "Validar {f} tipo entero"
    salience 100
when
    $rule: Rule( $data : data.get("{f}"), isNotEmpty($data), !isInteger($data), !isNegative($data) )
then
    $rule.put( "{f}", "Error en Estructura. Inconsistencia en el campo {f} con el valor: '" + $data.toString() + "', el campo debe ser numérico entero, pero contiene un valor inválido. Por favor revisar el lineamiento y validar la línea: ." );
end

// Regla: {f} valor positivo
rule "Validar {f} valor positivo"
    salience 80
when
    $rule: Rule( $data : data.get("{f}"), isNotEmpty($data), isNegative($data) )
then
    $rule.put( "{f}", "Error en Estructura. Inconsistencia en el campo {f} con el valor: '" + $data.toString() + "', el campo acepta valores númericos positivos o iguales a 0, por favor validar la línea: ." );
end

// Regla: {f} longitud
rule "Validar {f} longitud"
    salience 70
when
    $rule: Rule( $data : data.get("{f}"), isNotEmpty($data), isInteger($data), !validarLongitud($data, 1, 20) )
then
    $rule.put( "{f}", "Error en Estructura. Inconsistencia en el campo {f} con el valor: '" + $data.toString() + "', tiene una longitud fuera del rango. Por favor revisar el lineamiento de cargue y validar la línea: ." );
end

// Regla: {f} válido
rule "Validar {f} correcto"
    salience 60
when
    $rule: Rule( $data : data.get("{f}"), isNotEmpty($data), isInteger($data), !isNegative($data), validarLongitud($data, 1, 20) )
then
    $rule.put("{f}_estado", "ok");
end

"""

with open("/home/diego_rincon/SuperServicios-Blend/api-rules-prueba/src/main/resources/rules/formato-74.drl", "a") as file:
    file.write(out)

print("Rules appended successfully!")
