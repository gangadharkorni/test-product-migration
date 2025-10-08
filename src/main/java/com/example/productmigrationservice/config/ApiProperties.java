package com.example.productmigrationservice.config;

import org.springframework.boot.context.properties.ConfigurationProperties;

import java.util.Map;

@ConfigurationProperties(prefix = "migration.api")
public class ApiProperties {

    private Map<String, WebClientConfig.EnvironmentConfig> environments;

    public Map<String, WebClientConfig.EnvironmentConfig> getEnvironments() {
        return environments;
    }

    public void setEnvironments(Map<String, WebClientConfig.EnvironmentConfig> environments) {
        this.environments = environments;
    }
}
