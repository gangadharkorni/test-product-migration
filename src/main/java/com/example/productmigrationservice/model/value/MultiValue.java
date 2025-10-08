package com.example.productmigrationservice.model.value;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * Represents a multi-valued attribute, containing a list of ValueEntry objects.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@JsonIgnoreProperties(ignoreUnknown = true)
public final class MultiValue implements Value {
    private List<ValueEntry> values;
}
