import os

fields_no = [
    "CV_INSUMOS_VARIOS",
    "CV_MANTENIMIENTOS",
    "CV_TOTALES_NCOMBUS",
    "MANT_ELECTRICOS",
    "MANT_MECANICOS",
    "MANT_ESTRUCTURAS",
    "MANT_GENERALES",
    "CF_NOMINA",
    "CF_ADMINISTRATIVOS",
    "CF_SEGUROS",
    "CF_IMPUESTOS",
    "CF_MISELANEOS",
    "COSTOS_TOTALES_OPE"
]

header = """package rules
import com.merkagro.sena.edu.co.apirulesprueba.dto.Rule

// FUNCIONES REUTILIZABLES

function boolean isNotEmpty(Object value) { return value != null && !value.toString().isBlank(); }

function boolean isInteger(Object value) {
    if (value == null) return false;
    String s = value.toString();
    return !s.isEmpty() && s.chars().allMatch(Character::isDigit);
}

function boolean isNegative(Object value) {
    if (value == null) return false;
    String s = value.toString();
    if (s.length() < 2 || s.charAt(0) != '-') return false;
    return s.chars().skip(1).allMatch(Character::isDigit);
}

function boolean isAlphanumeric(Object value) {
    if(value == null) return false;
    return value.toString().chars().allMatch(c -> (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9'));
}

function boolean validarLongitud(Object value, int min, int max) {
    if(value == null) return false;
    int len = value.toString().length();
    return len >= min && len <= max;
}

// ============================================================================
// CAMPO: CODIGO_SIC
// ============================================================================

// Regla: CODIGO_SIC obligatorio
rule "Validar CODIGO_SIC requerido"
    salience 100
when
    $rule: Rule( $data : data.get("CODIGO_SIC"), !isNotEmpty($data) )
then
    $rule.put( "CODIGO_SIC", "Error en Estructura. Inconsistencia en el campo CODIGO_SIC con el valor: '" + ($data != null ? $data.toString() : "") + "', el campo está vacío. Por favor revisar el lineamiento y validar la línea: ." );
end

// Regla: CODIGO_SIC formato válido (longitud exacta 4)
rule "Validar CODIGO_SIC formato"
    salience 90
when
    $rule: Rule( $data : data.get("CODIGO_SIC"), isNotEmpty($data), !validarLongitud($data, 4, 4) )
then
    $rule.put( "CODIGO_SIC", "Error en Estructura. Inconsistencia en el campo CODIGO_SIC con el valor: '" + $data.toString() + "', tiene una longitud fuera del rango. Por favor revisar el lineamiento de cargue y validar la línea: ." );
end

// Regla: CODIGO_SIC debe ser STRING
rule "Validar CODIGO_SIC tipo STRING"
    salience 80
when
    $rule: Rule( $data : data.get("CODIGO_SIC"), isNotEmpty($data), validarLongitud($data, 4, 4), !isAlphanumeric($data) )
then
    $rule.put( "CODIGO_SIC", "Error en Estructura. Inconsistencia en el campo CODIGO_SIC con el valor: '" + $data.toString() + "' contiene caracteres no permitidos( puntos, tildes, guiones, etc. ), por favor revisar el lineamiento de cargue y validar la línea: ." );
end

// Regla: CODIGO_SIC válido
rule "Validar CODIGO_SIC correcto"
    salience 70
when
    $rule: Rule( $data : data.get("CODIGO_SIC"), isNotEmpty($data), validarLongitud($data, 4, 4), isAlphanumeric($data) )
then
    $rule.put("CODIGO_SIC_estado", "ok");
end

"""

body = ""
for f in fields_no:
    body += f"""// ============================================================================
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

with open("/home/diego_rincon/SuperServicios-Blend/api-rules-prueba/src/main/resources/rules/formato-72.drl", "w") as file:
    file.write(header + body)

print("Formato 72 replaced successfully!")
