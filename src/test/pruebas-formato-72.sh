#!/bin/bash
# Pruebas de auditoría - Formato 72: Costos de Generación
# Endpoint: POST http://localhost:8080/api/rules/run

BASE_URL="http://localhost:8080/api/rules/run"
PASS=0
FAIL=0

run_test() {
    local nombre="$1"
    local payload="$2"
    local campo_esperado="$3"
    local tipo_esperado="$4"  # "error" | "ok"

    echo ""
    echo "========================================"
    echo "TEST: $nombre"
    echo "========================================"

    respuesta=$(curl -s -X POST "$BASE_URL" \
        -H "Content-Type: application/json" \
        -d "$payload")

    echo "Respuesta: $respuesta"

    if [ "$tipo_esperado" = "ok" ]; then
        if echo "$respuesta" | grep -q "\"${campo_esperado}_estado\":\"ok\""; then
            echo "RESULTADO: PASS - Campo $campo_esperado marcado como ok"
            PASS=$((PASS + 1))
        else
            echo "RESULTADO: FAIL - Se esperaba ${campo_esperado}_estado: ok"
            FAIL=$((FAIL + 1))
        fi
    else
        if echo "$respuesta" | grep -q "\"$campo_esperado\""; then
            echo "RESULTADO: PASS - Error detectado en $campo_esperado"
            PASS=$((PASS + 1))
        else
            echo "RESULTADO: FAIL - No se detectó error en $campo_esperado"
            FAIL=$((FAIL + 1))
        fi
    fi
}

# ==============================================================================
# BLOQUE 1: CODIGO_SIC
# ==============================================================================

run_test "CODIGO_SIC - vacío (obligatorio)" \
'{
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
}' "CODIGO_SIC" "error"

run_test "CODIGO_SIC - longitud incorrecta (3 caracteres)" \
'{
  "data": {
    "CODIGO_SIC": "AB1",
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
}' "CODIGO_SIC" "error"

run_test "CODIGO_SIC - longitud incorrecta (5 caracteres)" \
'{
  "data": {
    "CODIGO_SIC": "AB123",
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
}' "CODIGO_SIC" "error"

run_test "CODIGO_SIC - caracteres especiales (tilde)" \
'{
  "data": {
    "CODIGO_SIC": "AB-1",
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
}' "CODIGO_SIC" "error"

run_test "CODIGO_SIC - válido (4 caracteres alfanuméricos)" \
'{
  "data": {
    "CODIGO_SIC": "AB12",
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
}' "CODIGO_SIC" "ok"

# ==============================================================================
# BLOQUE 2: ENERGIA_GENERADA
# ==============================================================================

run_test "ENERGIA_GENERADA - vacío (obligatorio)" \
'{
  "data": {
    "CODIGO_SIC": "AB12",
    "ENERGIA_GENERADA": "",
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
}' "ENERGIA_GENERADA" "error"

run_test "ENERGIA_GENERADA - valor negativo" \
'{
  "data": {
    "CODIGO_SIC": "AB12",
    "ENERGIA_GENERADA": "-500",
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
}' "ENERGIA_GENERADA" "error"

run_test "ENERGIA_GENERADA - valor decimal (no entero)" \
'{
  "data": {
    "CODIGO_SIC": "AB12",
    "ENERGIA_GENERADA": "1000.5",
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
}' "ENERGIA_GENERADA" "error"

run_test "ENERGIA_GENERADA - longitud excede 20 dígitos" \
'{
  "data": {
    "CODIGO_SIC": "AB12",
    "ENERGIA_GENERADA": "123456789012345678901",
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
}' "ENERGIA_GENERADA" "error"

run_test "ENERGIA_GENERADA - valor cero (borde inferior)" \
'{
  "data": {
    "CODIGO_SIC": "AB12",
    "ENERGIA_GENERADA": "0",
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
}' "ENERGIA_GENERADA" "ok"

run_test "ENERGIA_GENERADA - válido" \
'{
  "data": {
    "CODIGO_SIC": "AB12",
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
}' "ENERGIA_GENERADA" "ok"

# ==============================================================================
# BLOQUE 3-15: CAMPOS OPCIONALES (CV_INSUMOS_VARIOS ... COSTOS_TOTALES_OPE)
# Se prueba el patrón con CV_INSUMOS_VARIOS como representante, luego
# un happy-path completo por cada campo restante.
# ==============================================================================

run_test "CV_INSUMOS_VARIOS - vacío (opcional, debe ser ok sin error)" \
'{
  "data": {
    "CODIGO_SIC": "AB12",
    "ENERGIA_GENERADA": "1000000",
    "CV_INSUMOS_VARIOS": "",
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
}' "CV_INSUMOS_VARIOS" "ok"

run_test "CV_INSUMOS_VARIOS - valor negativo" \
'{
  "data": {
    "CODIGO_SIC": "AB12",
    "ENERGIA_GENERADA": "1000000",
    "CV_INSUMOS_VARIOS": "-200",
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
}' "CV_INSUMOS_VARIOS" "error"

run_test "CV_INSUMOS_VARIOS - valor decimal (no entero)" \
'{
  "data": {
    "CODIGO_SIC": "AB12",
    "ENERGIA_GENERADA": "1000000",
    "CV_INSUMOS_VARIOS": "500.50",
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
}' "CV_INSUMOS_VARIOS" "error"

run_test "CV_INSUMOS_VARIOS - longitud excede 20 dígitos" \
'{
  "data": {
    "CODIGO_SIC": "AB12",
    "ENERGIA_GENERADA": "1000000",
    "CV_INSUMOS_VARIOS": "123456789012345678901",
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
}' "CV_INSUMOS_VARIOS" "error"

# Happy-path para cada campo opcional restante
for CAMPO in CV_MANTENIMIENTOS CV_TOTALES_NCOMBUS MANT_ELECTRICOS MANT_MECANICOS MANT_ESTRUCTURAS MANT_GENERALES CF_NOMINA CF_ADMINISTRATIVOS CF_SEGUROS CF_IMPUESTOS CF_MISELANEOS COSTOS_TOTALES_OPE; do
    run_test "${CAMPO} - válido (500000)" \
    "{
      \"data\": {
        \"CODIGO_SIC\": \"AB12\",
        \"ENERGIA_GENERADA\": \"1000000\",
        \"CV_INSUMOS_VARIOS\": \"500000\",
        \"CV_MANTENIMIENTOS\": \"500000\",
        \"CV_TOTALES_NCOMBUS\": \"500000\",
        \"MANT_ELECTRICOS\": \"500000\",
        \"MANT_MECANICOS\": \"500000\",
        \"MANT_ESTRUCTURAS\": \"500000\",
        \"MANT_GENERALES\": \"500000\",
        \"CF_NOMINA\": \"500000\",
        \"CF_ADMINISTRATIVOS\": \"500000\",
        \"CF_SEGUROS\": \"500000\",
        \"CF_IMPUESTOS\": \"500000\",
        \"CF_MISELANEOS\": \"500000\",
        \"COSTOS_TOTALES_OPE\": \"500000\"
      },
      \"lineNumber\": 2,
      \"fileName\": \"CostosGeneracion_500_72_112025.csv\",
      \"rules\": [\"formato-72\"],
      \"formato\": \"72\",
      \"total_records\": 1
    }" "$CAMPO" "ok"

    run_test "${CAMPO} - valor negativo" \
    "{
      \"data\": {
        \"CODIGO_SIC\": \"AB12\",
        \"ENERGIA_GENERADA\": \"1000000\",
        \"CV_INSUMOS_VARIOS\": \"500000\",
        \"CV_MANTENIMIENTOS\": \"500000\",
        \"CV_TOTALES_NCOMBUS\": \"500000\",
        \"MANT_ELECTRICOS\": \"500000\",
        \"MANT_MECANICOS\": \"500000\",
        \"MANT_ESTRUCTURAS\": \"500000\",
        \"MANT_GENERALES\": \"500000\",
        \"CF_NOMINA\": \"500000\",
        \"CF_ADMINISTRATIVOS\": \"500000\",
        \"CF_SEGUROS\": \"500000\",
        \"CF_IMPUESTOS\": \"500000\",
        \"CF_MISELANEOS\": \"500000\",
        \"COSTOS_TOTALES_OPE\": \"500000\",
        \"$CAMPO\": \"-1\"
      },
      \"lineNumber\": 2,
      \"fileName\": \"CostosGeneracion_500_72_112025.csv\",
      \"rules\": [\"formato-72\"],
      \"formato\": \"72\",
      \"total_records\": 1
    }" "$CAMPO" "error"
done

# ==============================================================================
# BLOQUE EXTRA: Payload completo válido (todos los campos correctos)
# ==============================================================================

echo ""
echo "========================================"
echo "TEST: Payload completo - todos los campos válidos"
echo "========================================"
curl -s -X POST "$BASE_URL" \
    -H "Content-Type: application/json" \
    -d '{
  "data": {
    "CODIGO_SIC": "AB12",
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
}' | python3 -m json.tool 2>/dev/null || echo "(instala python3 para pretty-print)"

# ==============================================================================
# RESUMEN
# ==============================================================================
echo ""
echo "========================================"
echo "RESUMEN: PASS=$PASS | FAIL=$FAIL | TOTAL=$((PASS + FAIL))"
echo "========================================"

# ==============================================================================
# INFORME DE HALLAZGOS POTENCIALES
# ==============================================================================
echo ""
echo "========================================"
echo "INFORME DE HALLAZGOS POTENCIALES"
echo "========================================"
echo ""
echo "1. REDUNDANCIAS:"
echo "   - NO se detectaron redundancias. Cada activation-group garantiza"
echo "     que solo una regla del grupo se dispara por campo."
echo ""
echo "2. COLISIONES DE SALIENCE:"
echo "   - CODIGO_SIC NO usa activation-group. Tiene saliences 100/90/80/70."
echo "     Las reglas 90, 80 y 70 no son mutuamente excluyentes con la 100,"
echo "     pero cada nivel chequea condiciones adicionales, por lo que no"
echo "     hay colisión real. Sin embargo, podría sobrescribir el error de"
echo "     'requerido' con el de 'formato' si la salience 90 también se activa."
echo "     RIESGO: si CODIGO_SIC está vacío, la regla 100 escribe el error,"
echo "     pero la 90 (!validarLongitud) también se dispara porque vacío no"
echo "     cumple la longitud → puede sobreescribir el mensaje de vacío."
echo "     RECOMENDACIÓN: agregar activation-group a CODIGO_SIC igual que"
echo "     el resto de campos, o agregar isNotEmpty como guarda en la regla 90."
echo ""
echo "3. INCONSISTENCIAS DE MENSAJES:"
echo "   - CV_INSUMOS_VARIOS usa 'númericos' (tilde incorrecta) en el mensaje"
echo "     de valor positivo, mientras que los demás campos usan 'numéricos'."
echo "   - CODIGO_SIC: el mensaje de campo vacío NO incluye el valor del campo"
echo "     (correcto), pero el de ENERGIA_GENERADA tampoco. Consistente."
echo "   - Los campos opcionales (3-15) no tienen regla de 'requerido',"
echo "     lo cual es correcto según el lineamiento."
echo "========================================"
