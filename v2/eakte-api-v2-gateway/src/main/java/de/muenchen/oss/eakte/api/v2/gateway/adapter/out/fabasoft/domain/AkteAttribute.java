package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain;

import java.util.Arrays;
import java.util.Set;
import java.util.stream.Collectors;
import lombok.Getter;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Getter
public enum AkteAttribute implements AttributeReferenceI {
    PARENT_ID("ELAKGOV@1.1001:apentry", AttributeType.OBJECT, null),
    TITEL("COOELAK@1.1001:objmlname", AttributeType.STRING, null),
    TITEL_STRING("COOSYSTEM@1.1:langstring", AttributeType.STRING, TITEL),
    NAME("COOSYSTEM@1.1:objname", AttributeType.STRING, null),
    BETREFF("COOELAK@1.1001:filesubj", AttributeType.STRINGLIST, null),
    ZUGRIFFSDEFINITION("FSCFOLIO@1.1001:objaccdef", AttributeType.OBJECT, null),
    ZUGRIFFSDEFINITION_VORGANG("CFGBAYERN@15.1400:procedureaccessdefinition", AttributeType.OBJECT, null),
    DFV_ID("EGOVTEMPLATE@15.1001:createdfromdefinition", AttributeType.OBJECT, null);

    private final String reference;
    private final AttributeType type;
    private final AttributeReferenceI parent;

    public static Set<String> getSearchReferences() {
        return Arrays.stream(values()).map(AttributeReferenceI::getSearchReference).collect(Collectors.toSet());
    }
}
