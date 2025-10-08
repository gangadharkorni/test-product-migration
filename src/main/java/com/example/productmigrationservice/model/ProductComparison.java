package com.example.productmigrationservice.model;

import com.fasterxml.jackson.annotation.JsonInclude;

/**
 * A data transfer object to hold the source and destination versions of a product for comparison.
 * @param source The product from the source environment.
 * @param destination The product from the destination environment (can be null if it doesn't exist).
 */
@JsonInclude(JsonInclude.Include.NON_NULL)
public record ProductComparison(Product source, Product destination) {
}
