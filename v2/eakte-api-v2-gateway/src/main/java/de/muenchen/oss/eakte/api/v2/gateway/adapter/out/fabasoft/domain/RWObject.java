package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain;

@SuppressWarnings("PMD.AbstractClassWithoutAbstractMethod")
public abstract class RWObject {
    /* default */ void validateType(final AttributeReferenceI reference, final AttributeType type) {
        if (!type.equals(reference.getType())) {
            throw new IllegalArgumentException(String.format("Attribute %s is not of type %s but %s", reference, type, reference.getType()));
        }
    }

    /* default */ void validateNoParent(final AttributeReferenceI reference) {
        if (reference.getParent() != null) {
            throw new IllegalArgumentException(String.format("Attribute parent is not supported by this method: %s", reference));
        }
    }
}
