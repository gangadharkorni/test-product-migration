package com.example.productmigrationservice.model;

import lombok.Data;

@Data
public class ProductNode {
    private final String id;
    private final String name;
    private final String objectType;
    private final boolean hasChildren;
}
