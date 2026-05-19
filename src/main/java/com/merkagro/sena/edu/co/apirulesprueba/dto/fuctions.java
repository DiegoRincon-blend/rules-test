package com.merkagro.sena.edu.co.apirulesprueba.dto;
import com.merkagro.sena.edu.co.apirulesprueba.dto.Rule;
import java.math.BigInteger;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.regex.Pattern;

public class fuctions {

    private static final Pattern INT_PATTERN = Pattern.compile("^-?\\d+$");
    private static final Pattern ALPHANUMERIC_PATTERN = Pattern.compile("^[A-Za-z0-9Ññ ]+$");
    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("dd-MM-yyyy");

    // FUNCIONES REUTILIZABLES

    public boolean isNotEmpty(Object value) {
        return value != null && !value.toString().isBlank();
    }

    boolean isInteger(Object value) {
        return value != null && INT_PATTERN.matcher(value.toString()).matches();
    }

    public boolean isAlphanumeric(Object value) {
        return value != null && ALPHANUMERIC_PATTERN.matcher(value.toString()).matches();
    }

    public boolean isDecimal(String value) {
        if (value == null || value.isBlank()) return false;
        try {
            Double.parseDouble(value.trim()); return true;
        } catch(Exception e) {
            return false;
        }
    }

    public boolean isValidDate(String value) {
        if (value == null || value.isBlank()) return false;
        try {
            LocalDate.parse(value, DATE_FORMATTER);
            return true;
        } catch(Exception e) {
            return false;
        }
    }

    public boolean isDecimalInRange(String value, int maxInt, int maxDec) {
        if (value == null || value.isBlank()) return false;
        String regex = "^-?\\d{1," + maxInt + "}(\\.\\d{1," + maxDec + "})?$";
        return value.matches(regex);
    }
}


