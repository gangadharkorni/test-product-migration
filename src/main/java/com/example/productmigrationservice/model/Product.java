package com.example.productmigrationservice.model;

import com.example.productmigrationservice.model.value.Value;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;
import java.util.Map;

/**
 * Represents a Product object based on the provided OpenAPI specification.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@JsonIgnoreProperties(ignoreUnknown = true)
public class Product {
    @JsonProperty("id")
    private String id;
    @JsonProperty("name")
    private String name;
    @JsonProperty("objectType")
    private String objectType;
    @JsonProperty("parent")
    private String parent;
    @JsonProperty("values")
    private Map<String, Value> values;
    @JsonProperty("references")
    private Map<String, Object> references;
    @JsonProperty("attributeLinks")
    private List<Object> attributeLinks;
    @JsonProperty("dataContainers")
    private Map<String, Object> dataContainers;
}