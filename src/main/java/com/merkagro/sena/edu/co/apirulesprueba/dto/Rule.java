package com.merkagro.sena.edu.co.apirulesprueba.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class Rule {
    private Map<String, Object> data;
    private List<String> rules;
    private Integer lineNumber;
    private String fileName;
    private String formato;
    private Integer total_records;
    
    @Builder.Default
    private Map<String, Object> errors = new HashMap<>();
    
    @Builder.Default
    private Map<String, Object> estados = new HashMap<>();

    public void put(String campo, String mensaje) {
        errors.put(campo, mensaje);
    }

    public void putEstado(String campo, String estado) {
        estados.put(campo, estado);
    }

    public Object get(String campo) {
        return data != null ? data.get(campo) : null;
    }
}