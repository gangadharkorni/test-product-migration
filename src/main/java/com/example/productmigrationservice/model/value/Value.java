package com.example.productmigrationservice.model.value;

import com.fasterxml.jackson.annotation.JsonSubTypes;
import com.fasterxml.jackson.annotation.JsonTypeInfo;

/**
 * A sealed interface representing a polymorphic Value type.
 * Jackson will deduce the correct subtype (SingleValue or MultiValue)
 * based on the properties present in the JSON data.
 */
@JsonTypeInfo(use = JsonTypeInfo.Id.DEDUCTION)
@JsonSubTypes({
    @JsonSubTypes.Type(SingleValue.class),
    @JsonSubTypes.Type(MultiValue.class)
})
public sealed interface Value permits SingleValue, MultiValue {
}
