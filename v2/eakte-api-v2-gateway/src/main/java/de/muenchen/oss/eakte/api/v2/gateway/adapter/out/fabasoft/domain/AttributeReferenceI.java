package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain;

import java.util.ArrayList;
import java.util.List;

public interface AttributeReferenceI {
    AttributeReferenceI getParent();

    String getReference();

    AttributeType getType();

    default String getSearchReference() {
        if (this.getParent() == null) {
            return this.getReference();
        }
        final List<String> references = new ArrayList<>();
        AttributeReferenceI nextReference = this;
        while (nextReference != null) {
            references.add(nextReference.getReference());
            nextReference = nextReference.getParent();
        }
        return String.join(".", references.reversed());
    }
}
