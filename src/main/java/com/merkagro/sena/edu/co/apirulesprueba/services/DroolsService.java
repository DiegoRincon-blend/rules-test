package com.merkagro.sena.edu.co.apirulesprueba.services;

import com.merkagro.sena.edu.co.apirulesprueba.config.DroolsBeanFactory;
import com.merkagro.sena.edu.co.apirulesprueba.dto.Rule;
import lombok.RequiredArgsConstructor;
import org.kie.api.runtime.KieSession;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class DroolsService {

    private final DroolsBeanFactory droolsBeanFactory;

    public Rule example(Rule rule){
        KieSession kieSession = droolsBeanFactory.getKieSession();
        try {
            kieSession.insert(rule);
            kieSession.fireAllRules();
        }finally {
            kieSession.dispose();
        }
        return rule;
    }
}