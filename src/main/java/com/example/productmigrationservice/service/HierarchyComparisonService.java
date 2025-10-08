package com.example.productmigrationservice.service;

import com.example.productmigrationservice.config.ComparisonProperties;
import com.example.productmigrationservice.model.HierarchyComparisonRequest;
import com.example.productmigrationservice.model.Product;
import com.example.productmigrationservice.model.ProductComparison;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.stereotype.Service;
import reactor.core.publisher.Flux;

import java.util.Map;

@Service
public class HierarchyComparisonService {

    private final MigrationService migrationService;
    private final ComparisonProperties comparisonProperties;
    private final ObjectMapper objectMapper;

    public HierarchyComparisonService(MigrationService migrationService, ComparisonProperties comparisonProperties, ObjectMapper objectMapper) {
        this.migrationService = migrationService;
        this.comparisonProperties = comparisonProperties;
        this.objectMapper = objectMapper;
    }

    public Flux<ProductComparison> compareHierarchy(HierarchyComparisonRequest request) {
        return findAllProductIdsInHierarchy(request.getSourceEnv(), request.getRootProductId())
                .flatMap(productId -> migrationService.compareProduct(productId, request.getSourceEnv(), request.getDestEnv()), 10)
                .filter(this::areProductsDifferent);
    }

    private Flux<String> findAllProductIdsInHierarchy(String env, String productId) {
        return Flux.just(productId)
                .concatWith(
                        migrationService.getChildrenIds(productId, env)
                                .flatMapMany(Flux::fromArray)
                                .flatMap(childId -> findAllProductIdsInHierarchy(env, childId), 10)
                );
    }

    private boolean areProductsDifferent(ProductComparison comparison) {
        Product source = comparison.source();
        Product destination = comparison.destination();

        if (destination == null) {
            return true; // Product exists in source but not destination
        }

        Map<String, Object> sourceMap = objectMapper.convertValue(source, Map.class);
        Map<String, Object> destMap = objectMapper.convertValue(destination, Map.class);

        // Get the nested "values" maps
        Object sourceValuesObj = sourceMap.get("values");
        Object destValuesObj = destMap.get("values");

        if (sourceValuesObj instanceof Map && destValuesObj instanceof Map) {
            Map<?, ?> sourceValues = (Map<?, ?>) sourceValuesObj;
            Map<?, ?> destValues = (Map<?, ?>) destValuesObj;

            // Remove excluded properties from the nested maps
            for (String key : comparisonProperties.getExclude()) {
                sourceValues.remove(key);
                destValues.remove(key);
            }
        }

        return !sourceMap.equals(destMap);
    }
}
