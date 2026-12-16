package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain;

import java.util.Arrays;
import java.util.Set;
import java.util.stream.Collectors;
import lombok.Getter;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Getter
public enum DokumentAttribute implements AttributeReferenceI {
    KLASSE("COOSYSTEM@1.1:objclass", AttributeType.OBJECT, null),
    KLASSE_REFERENCE("COOSYSTEM@1.1:fullreference", AttributeType.STRING, KLASSE),
    VORGANG_ID("COOELAK@1.1001:referrednumber", AttributeType.OBJECT, null),
    TITEL("COOELAK@1.1001:objmlname", AttributeType.STRING, null),
    TITEL_STRING("COOSYSTEM@1.1:langstring", AttributeType.STRING, TITEL),
    BETREFF("COOELAK@1.1001:filesubj", AttributeType.STRINGLIST, null),
    HINWEIS("DEPRECONFIG@15.1001:fileaddsubj", AttributeType.STRING, null),
    DOKUMENTENTYP("COOELAK@1.1001:subfiletype", AttributeType.OBJECT, null),
    DOKUMENTENTYP_NAME("COOSYSTEM@1.1:objname", AttributeType.STRING, DOKUMENTENTYP),
    DATUM("COOELAK@1.1001:delivery", AttributeType.DATE, null),
    ZUGRIFFSDEFINITION("FSCFOLIO@1.1001:objaccdef", AttributeType.OBJECT, null);

    private final String reference;
    private final AttributeType type;
    private final AttributeReferenceI parent;

    public static Set<String> getSearchReferences() {
        return Arrays.stream(values()).map(AttributeReferenceI::getSearchReference).collect(Collectors.toSet());
    }
}
