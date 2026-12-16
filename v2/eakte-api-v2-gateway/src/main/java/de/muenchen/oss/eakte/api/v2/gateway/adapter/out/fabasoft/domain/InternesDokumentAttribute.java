package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain;

import java.util.Arrays;
import java.util.Set;
import java.util.stream.Collectors;
import lombok.Getter;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Getter
public enum InternesDokumentAttribute implements AttributeReferenceI {
    ANLAGEN_BESCHREIBUNG("COOELAK@1.1001:incattachments", AttributeType.STRING, null);

    private final String reference;
    private final AttributeType type;
    private final AttributeReferenceI parent;

    public static Set<String> getSearchReferences() {
        return Arrays.stream(values()).map(AttributeReferenceI::getSearchReference).collect(Collectors.toSet());
    }
}
