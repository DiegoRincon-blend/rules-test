package com.merkagro.sena.edu.co.apirulesprueba.controller;

import com.merkagro.sena.edu.co.apirulesprueba.dto.Rule;
import com.merkagro.sena.edu.co.apirulesprueba.services.DroolsService;
import lombok.RequiredArgsConstructor;
import org.kie.api.runtime.KieSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/rules/")
@RequiredArgsConstructor
public class RulesController {

    private final DroolsService droolsService;

    @PostMapping("/run")
    public ResponseEntity<?> executeRules(@RequestBody Rule request) {
        if (request.getRules() == null || request.getRules().isEmpty()) {
            return ResponseEntity.badRequest().body("No se enviaron reglas");
        }
        Rule result= droolsService.example(request);
        Map<String, Object> resultados = new HashMap<>();
        resultados.putAll(request.getErrors());
        resultados.putAll(request.getEstados());
        return ResponseEntity.ok(resultados);
    }
}