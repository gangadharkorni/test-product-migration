package com.example.productmigrationservice.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.reactive.function.client.WebClient;

import java.util.HashMap;
import java.util.Map;

@Configuration
public class WebClientConfig {

    @Bean
    public Map<String, WebClient> webClients(ApiProperties apiProperties, WebClient.Builder webClientBuilder) {
        Map<String, WebClient> webClients = new HashMap<>();
        apiProperties.getEnvironments().forEach((name, config) -> {
            webClients.put(name, webClientBuilder.baseUrl(config.getBaseUrl())
                    .defaultHeaders(headers -> headers.setBasicAuth(config.getUsername(), config.getPassword()))
                    .build());
        });
        return webClients;
    }

    @Bean
    public WebClient.Builder webClientBuilder() {
        return WebClient.builder();
    }

    public static class EnvironmentConfig {
        private String baseUrl;
        private String username;
        private String password;
        private String context;
        private String workspace;

        public String getBaseUrl() {
            return baseUrl;
        }

        public void setBaseUrl(String baseUrl) {
            this.baseUrl = baseUrl;
        }

        public String getUsername() {
            return username;
        }

        public void setUsername(String username) {
            this.username = username;
        }

        public String getPassword() {
            return password;
        }

        public void setPassword(String password) {
            this.password = password;
        }

        public String getContext() {
            return context;
        }

        public void setContext(String context) {
            this.context = context;
        }

        public String getWorkspace() {
            return workspace;
        }

        public void setWorkspace(String workspace) {
            this.workspace = workspace;
        }
    }
}
