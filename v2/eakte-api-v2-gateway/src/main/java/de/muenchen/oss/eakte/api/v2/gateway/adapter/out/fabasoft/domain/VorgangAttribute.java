package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain;

import java.util.Arrays;
import java.util.Set;
import java.util.stream.Collectors;
import lombok.Getter;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Getter
public enum VorgangAttribute implements AttributeReferenceI {
    AKTE_ID("COOELAK@1.1001:referrednumber", AttributeType.OBJECT, null),
    TITEL("COOELAK@1.1001:objmlname", AttributeType.STRING, null),
    TITEL_STRING("COOSYSTEM@1.1:langstring", AttributeType.STRING, TITEL),
    BETREFF("COOELAK@1.1001:filesubj", AttributeType.STRINGLIST, null),
    HINWEIS("DEPRECONFIG@15.1001:procsubject", AttributeType.STRING, null),
    STATUS("FSCFOLIO@1.1001:objdocstate", AttributeType.ENUM, null),
    BEARBEITUNGSSTATUS("FSCFOLIO@1.1001:bostate", AttributeType.STRING, null),
    BEARBEITUNGSSTATUS_NAME("name", AttributeType.STRING, BEARBEITUNGSSTATUS),
    ZUGRIFFSDEFINITION("FSCFOLIO@1.1001:objaccdef", AttributeType.OBJECT, null),
    AUFBEWAHRUNG("COOELAK@1.1001:filelifetime", AttributeType.AGGREGATE, null),
    ORIGINAL_MEDIUM("COOELAK@1.1001:filetype", AttributeType.ENUM, null);

    private final String reference;
    private final AttributeType type;
    private final AttributeReferenceI parent;

    public static Set<String> getSearchReferences() {
        return Arrays.stream(values()).map(AttributeReferenceI::getSearchReference).collect(Collectors.toSet());
    }
}
