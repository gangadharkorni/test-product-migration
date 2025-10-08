package com.example.productmigrationservice.controller;

import com.example.productmigrationservice.model.HierarchyComparisonRequest;
import com.example.productmigrationservice.model.ProductComparison;
import com.example.productmigrationservice.service.HierarchyComparisonService;
import com.example.productmigrationservice.service.ProductHierarchyService;
import com.example.productmigrationservice.model.ProductNode;
import org.springframework.web.bind.annotation.*;
import reactor.core.publisher.Flux;
import reactor.core.publisher.Mono;

@RestController
@RequestMapping("/api/v1/hierarchy")
public class ProductHierarchyController {

    private final ProductHierarchyService productHierarchyService;
    private final HierarchyComparisonService hierarchyComparisonService;

    public ProductHierarchyController(ProductHierarchyService productHierarchyService, HierarchyComparisonService hierarchyComparisonService) {
        this.productHierarchyService = productHierarchyService;
        this.hierarchyComparisonService = hierarchyComparisonService;
    }

    @PostMapping("/compare")
    public Flux<ProductComparison> compareHierarchy(@RequestBody HierarchyComparisonRequest request) {
        return hierarchyComparisonService.compareHierarchy(request);
    }

    @GetMapping("/products/{id}")
    public Mono<ProductNode> getProduct(@PathVariable String id, @RequestParam String environment) {
        return productHierarchyService.getProductNode(environment, id);
    }

    @GetMapping("/products/{id}/children")
    public Flux<ProductNode> getChildren(@PathVariable String id, @RequestParam String environment) {
        return productHierarchyService.getChildrenNodes(environment, id);
    }
}
