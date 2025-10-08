package com.example.productmigrationservice.model;

import lombok.Data;

@Data
public class HierarchyComparisonRequest {
    private String rootProductId;
    private String sourceEnv;
    private String destEnv;
}
