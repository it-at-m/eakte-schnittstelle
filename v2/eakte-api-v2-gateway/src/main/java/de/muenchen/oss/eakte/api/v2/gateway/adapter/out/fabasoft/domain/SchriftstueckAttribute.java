package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain;

import java.util.Arrays;
import java.util.Set;
import java.util.stream.Collectors;
import lombok.Getter;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Getter
public enum SchriftstueckAttribute implements AttributeReferenceI {
    DOKUMENT_ID("COOELAK@1.1001:referrednumber", AttributeType.OBJECT, null),
    BETREFF("COOELAK@1.1001:filesubj", AttributeType.STRINGLIST, null),
    DATEI("COOSYSTEM@1.1:content", AttributeType.AGGREGATE, null),
    DATEI_ENDUNG("COOSYSTEM@1.1:contextension", AttributeType.STRING, DATEI),
    DATEI_GROESSE("COOSYSTEM@1.1:contsize", AttributeType.INTEGER, DATEI);

    private final String reference;
    private final AttributeType type;
    private final AttributeReferenceI parent;

    public static Set<String> getSearchReferences() {
        return Arrays.stream(values()).map(AttributeReferenceI::getSearchReference).collect(Collectors.toSet());
    }
}
