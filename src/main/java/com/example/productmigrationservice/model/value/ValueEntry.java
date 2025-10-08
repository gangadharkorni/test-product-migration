package com.example.productmigrationservice.model.value;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Represents an atomic value entry, which can contain a value, a valueId for LOVs, and a unit.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@JsonIgnoreProperties(ignoreUnknown = true)
public class ValueEntry {
    private String value;
    private String valueId;
    private String unit;
}