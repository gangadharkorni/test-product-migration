package com.example.productmigrationservice.controller;

import com.example.productmigrationservice.model.ProductComparison;
import com.example.productmigrationservice.service.MigrationService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.reactive.function.client.WebClientResponseException;
import reactor.core.publisher.Mono;

@RestController
@RequestMapping("/api/v1")
public class MigrationController {

    private final MigrationService migrationService;
    private final Logger logger  = LoggerFactory.getLogger(MigrationController.class);

    public MigrationController(MigrationService migrationService) {
        this.migrationService = migrationService;
    }

    @GetMapping("/comparison/{productId}")
    public Mono<ResponseEntity<ProductComparison>> compareProduct(
            @PathVariable String productId,
            @RequestParam String sourceEnv,
            @RequestParam String destEnv) {
        logger.info("Received request to compare product with id {} between source {} and destination {}", productId, sourceEnv, destEnv);
        return migrationService.compareProduct(productId, sourceEnv, destEnv)
                .map(ResponseEntity::ok)
                .doOnSuccess(responseEntity -> {
                    if (responseEntity.getBody() != null) {
                        System.out.println("Comparison successful for product ID " + productId + ". Response: " + responseEntity.getBody());
                    }
                })
                .onErrorResume(WebClientResponseException.class, e -> {
                    System.err.println("Comparison failed for product ID " + productId + ": " + e.getMessage());
                    return Mono.just(ResponseEntity.status(e.getStatusCode()).body(null));
                });
    }

    @PostMapping("/migrations/products/{productId}")
    public Mono<ResponseEntity<String>> migrateProduct(@PathVariable String productId, @RequestParam String sourceEnv, @RequestParam String destEnv) {
        return migrationService.migrateProduct(productId, sourceEnv, destEnv)
                .map(product -> ResponseEntity.ok("Successfully migrated product ID: " + product.getId()))
                .onErrorResume(WebClientResponseException.class, e -> {
                    String errorBody = "Migration failed. Status: " + e.getStatusCode() + ". Response: " + e.getResponseBodyAsString();
                    System.err.println(errorBody);
                    return Mono.just(ResponseEntity.status(e.getStatusCode()).body(e.getResponseBodyAsString()));
                })
                .onErrorResume(e -> {
                    // Fallback for any other exception
                    String errorMsg = "An unexpected error occurred: " + e.getMessage();
                    System.err.println(errorMsg);
                    return Mono.just(ResponseEntity.status(500).body(errorMsg));
                });
    }
}
