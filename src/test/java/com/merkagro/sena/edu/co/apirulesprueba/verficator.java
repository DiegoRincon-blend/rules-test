package com.merkagro.sena.edu.co.apirulesprueba;

public class verficator {

    public static void main(String[] args) {
        // Casos de prueba
        Object[] pruebas = {"123", " 456 ", "12.3", "abc", "", null, "-10"};

        for (Object p : pruebas) {
            System.out.println("¿Es '" + p + "' un entero?: " + isInteger(p));
        }
    }

    public static boolean isInteger(Object value) {
        if (value == null) return false;
        String s = value.toString();
        return !s.isEmpty() && s.chars().allMatch(Character::isDigit);
    }
}