package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.mapper;

import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.AkteAttribute;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.ResultObject;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.akte.AkteResponse;
import java.util.List;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class FabasoftAkteMapper {
    private final FabasoftAttributeMapper attributeMapper;
    private final DefaultAttributeMapper defaultAttributeMapper;

    public List<AkteResponse> toDomain(final List<ResultObject> results) {
        return results.stream().map(this::toDomain).toList();
    }

    public AkteResponse toDomain(final ResultObject result) {
        final Map<String, List<Object>> referenceValueMap = attributeMapper.toReferenceValueMap(result.attributes());
        return AkteResponse.builder()
                .id(result.coo())
                .aktenplaneintragId(attributeMapper.getTypedSingle(referenceValueMap, AkteAttribute.PARENT_ID.getSearchReference(), String.class).orElse(null))
                .name(result.name())
                .titel(attributeMapper.getTypedSingle(referenceValueMap, AkteAttribute.TITEL_STRING.getSearchReference(), String.class).orElseThrow())
                .betreff(attributeMapper.getTypedSingle(referenceValueMap, AkteAttribute.BETREFF.getSearchReference(), String.class).orElse(null))
                .zugriffsdefinition(
                        defaultAttributeMapper.zugriffsdefinitionToText(
                                attributeMapper.getTypedSingle(referenceValueMap, AkteAttribute.ZUGRIFFSDEFINITION.getSearchReference(), String.class)
                                        .orElse(null)))
                .zugriffsdefinitionVorgang(
                        defaultAttributeMapper.zugriffsdefinitionToText(
                                attributeMapper.getTypedSingle(referenceValueMap, AkteAttribute.ZUGRIFFSDEFINITION_VORGANG.getSearchReference(), String.class)
                                        .orElse(null)))
                .dfvId(attributeMapper.getTypedSingle(referenceValueMap, AkteAttribute.DFV_ID.getSearchReference(), String.class).orElse(null))
                .weitereEigenschaften(attributeMapper.toDomain(result.attributes(), AkteAttribute.getSearchReferences()))
                .build();
    }
}
