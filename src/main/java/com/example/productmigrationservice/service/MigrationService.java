package com.example.productmigrationservice.service;

import com.example.productmigrationservice.config.ApiProperties;
import com.example.productmigrationservice.config.ComparisonProperties;
import com.example.productmigrationservice.config.WebClientConfig;
import com.example.productmigrationservice.model.Product;
import com.example.productmigrationservice.model.ProductComparison;
import com.example.productmigrationservice.model.value.Value;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.stereotype.Service;
import org.springframework.web.reactive.function.client.WebClient;
import org.springframework.web.reactive.function.client.WebClientResponseException;
import reactor.core.publisher.Mono;

import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

@Service
public class MigrationService {

    private final Map<String, WebClient> webClients;
    private final ApiProperties apiProperties;
    private final ComparisonProperties comparisonProperties;
    private final ObjectMapper objectMapper;

    public MigrationService(Map<String, WebClient> webClients, ApiProperties apiProperties, ComparisonProperties comparisonProperties, ObjectMapper objectMapper) {
        this.webClients = webClients;
        this.apiProperties = apiProperties;
        this.comparisonProperties = comparisonProperties;
        this.objectMapper = objectMapper;
    }

    private Product cleanProduct(Product product) {
        if (product == null) {
            return null;
        }

        // 1. Clean and sort the top-level "values" map
        if (product.getValues() != null) {
            product.setValues(cleanValuesMap(product.getValues()));
        }

        // 2. Clean and sort the "references" map and its nested structures
        if (product.getReferences() != null) {
            // Sort top-level references map by key
            Map<String, Object> sortedReferences = new TreeMap<>(product.getReferences());

            // Clean each reference object within the map
            sortedReferences.forEach((key, value) -> {
                if (value instanceof Map) {
                    Map<String, Object> refValueMap = (Map<String, Object>) value;
                    Object refsListObj = refValueMap.get("references");

                    if (refsListObj instanceof List) {
                        List<Map<String, Object>> refsList = (List<Map<String, Object>>) refsListObj;

                        // For each reference in the list, clean its nested values
                        for (Map<String, Object> ref : refsList) {
                            Object nestedValuesObj = ref.get("values");
                            if (nestedValuesObj instanceof Map) {
                                Map<String, Value> nestedValues = objectMapper.convertValue(nestedValuesObj, new TypeReference<>() {});
                                ref.put("values", cleanValuesMap(nestedValues));
                            }
                        }

                        // Now, sort the list of references by target
                        refsList.sort(Comparator.comparing(o -> (String) o.get("target")));
                    }
                }
            });
            product.setReferences(sortedReferences);
        }

        return product;
    }

    private Map<String, Value> cleanValuesMap(Map<String, Value> values) {
        Map<String, Value> sortedValues = new TreeMap<>(values);
        for (String key : comparisonProperties.getExclude()) {
            sortedValues.remove(key);
        }
        return sortedValues;
    }

    public Mono<ProductComparison> compareProduct(String productId, String sourceEnv, String destEnv) {
        Mono<Product> sourceMono = fetchProduct(productId, sourceEnv).map(this::cleanProduct);
        Mono<Product> destMono = fetchProduct(productId, destEnv)
                .map(this::cleanProduct)
                .onErrorResume(WebClientResponseException.NotFound.class, e -> Mono.empty());

        return Mono.zip(sourceMono, destMono.defaultIfEmpty(new Product()))
                .map(tuple -> new ProductComparison(tuple.getT1(), tuple.getT2().getId() == null ? null : tuple.getT2()));
    }

    public Mono<Product> migrateProduct(String productId, String sourceEnv, String destEnv) {
        return fetchProduct(productId, sourceEnv)
                .map(product -> {
                    if (product.getValues() != null) {
                        product.getValues().remove("a_Notification_Url");
                    }
                    return product;
                })
                .flatMap(product -> postProductToDestination(product, destEnv));
    }

    public Mono<Product> fetchProduct(String productId, String env) {
        WebClient webClient = webClients.get(env);
        WebClientConfig.EnvironmentConfig config = apiProperties.getEnvironments().get(env);

        return webClient.get()
                .uri(uriBuilder -> uriBuilder
                        .path("/products/{id}")
                        .queryParam("context", config.getContext())
                        .queryParam("workspace", config.getWorkspace())
                        .build(productId))
                .retrieve()
                .bodyToMono(Product.class);
    }

    public Mono<String[]> getChildrenIds(String parentId, String env) {
        WebClient webClient = webClients.get(env);
        WebClientConfig.EnvironmentConfig config = apiProperties.getEnvironments().get(env);

        return webClient.get()
                .uri(uriBuilder -> uriBuilder
                        .path("/products/{id}/children")
                        .queryParam("context", config.getContext())
                        .queryParam("workspace", config.getWorkspace())
                        .build(parentId))
                .retrieve()
                .bodyToMono(String[].class);
    }

    private Mono<Product> postProductToDestination(Product product, String env) {
        WebClient webClient = webClients.get(env);
        WebClientConfig.EnvironmentConfig config = apiProperties.getEnvironments().get(env);

        return webClient.put()
                .uri(uriBuilder -> uriBuilder
                        .path("/products/{id}")
                        .queryParam("allow-overwrite", "true")
                        .queryParam("context", config.getContext())
                        .queryParam("workspace", config.getWorkspace())
                        .build(product.getId()))
                .bodyValue(product)
                .retrieve()
                .bodyToMono(Product.class)
                .log();
    }
}
