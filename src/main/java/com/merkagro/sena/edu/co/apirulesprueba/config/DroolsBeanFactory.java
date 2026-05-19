package com.merkagro.sena.edu.co.apirulesprueba.config;

import jakarta.annotation.PostConstruct;
import org.kie.api.KieServices;
import org.kie.api.builder.KieBuilder;
import org.kie.api.builder.KieFileSystem;
import org.kie.api.builder.KieRepository;
import org.kie.api.builder.ReleaseId;
import org.kie.api.runtime.KieContainer;
import org.kie.api.runtime.KieSession;
import org.kie.internal.io.ResourceFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

@Component
public class DroolsBeanFactory {

    @Value("${drools.rule.file}")
    private String ruleFile;

    private final KieServices kieServices = KieServices.Factory.get();
    private KieContainer kieContainer;

    @PostConstruct
    public void setup() {
        KieFileSystem kfs = kieServices.newKieFileSystem();
        kfs.write(ResourceFactory.newClassPathResource(ruleFile));
        KieBuilder kb = kieServices.newKieBuilder(kfs);
        kb.buildAll();

        if (kb.getResults().hasMessages(org.kie.api.builder.Message.Level.ERROR)) {
            throw new RuntimeException("Error compilando reglas: " + kb.getResults().toString());
        }

        this.kieContainer = kieServices.newKieContainer(kb.getKieModule().getReleaseId());
    }

    public KieSession getKieSession() {
        if (this.kieContainer == null) {
            setup();
        }
        return this.kieContainer.newKieSession();
    }
}