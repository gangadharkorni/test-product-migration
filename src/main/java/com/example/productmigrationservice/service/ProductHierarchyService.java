package com.example.productmigrationservice.service;

import com.example.productmigrationservice.model.ProductNode;
import com.example.productmigrationservice.model.Product;
import org.springframework.stereotype.Service;
import reactor.core.publisher.Flux;
import reactor.core.publisher.Mono;

@Service
public class ProductHierarchyService {

    private final MigrationService migrationService;

    public ProductHierarchyService(MigrationService migrationService) {
        this.migrationService = migrationService;
    }

    public Mono<ProductNode> getProductNode(String environment, String id) {
        Mono<Product> productMono = migrationService.fetchProduct(id, environment);
        Mono<String[]> childrenMono = migrationService.getChildrenIds(id, environment);

        return Mono.zip(productMono, childrenMono)
                .map(tuple -> {
                    Product product = tuple.getT1();
                    String[] children = tuple.getT2();
                    return new ProductNode(product.getId(), product.getName(), product.getObjectType(), children != null && children.length > 0);
                });
    }

    public Flux<ProductNode> getChildrenNodes(String environment, String parentId) {
        return migrationService.getChildrenIds(parentId, environment)
                .flatMapMany(Flux::fromArray)
                .flatMap(childId -> getProductNode(environment, childId));
    }
}
