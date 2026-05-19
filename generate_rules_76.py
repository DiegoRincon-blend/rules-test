import os

fields_info = [
    ("COSTO_PARADA", 20),
    ("TIEMPO_DETENCION_PLANTA", 4),
    ("NUM_ARRANQUE", 4),
    ("NUM_PARADA", 20),
    ("CST_ARRNQ_PAR", 20),
    ("CV_TOTALES_NCOMB", 20)
]

out = "\n"

for f, length in fields_info:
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
    $rule: Rule( $data : data.get("{f}"), isNotEmpty($data), isInteger($data), !validarLongitud($data, 1, {length}) )
then
    $rule.put( "{f}", "Error en Estructura. Inconsistencia en el campo {f} con el valor: '" + $data.toString() + "', tiene una longitud fuera del rango. Por favor revisar el lineamiento de cargue y validar la línea: ." );
end

// Regla: {f} válido
rule "Validar {f} correcto"
    salience 60
when
    $rule: Rule( $data : data.get("{f}"), isNotEmpty($data), isInteger($data), !isNegative($data), validarLongitud($data, 1, {length}) )
then
    $rule.put("{f}_estado", "ok");
end

"""

with open("/home/diego_rincon/SuperServicios-Blend/api-rules-prueba/src/main/resources/rules/formato-76.drl", "a") as file:
    file.write(out)

print("Rules for Formato 76 appended successfully!")
