package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.mapper;

import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.ResultObject;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.SchriftstueckAttribute;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.SchriftstueckResponse;

import java.math.BigInteger;
import java.util.List;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class FabasoftSchriftstueckMapper {
    private final FabasoftAttributeMapper attributeMapper;

    public List<SchriftstueckResponse> toDomain(final List<ResultObject> results) {
        return results.stream().map(this::toDomain).toList();
    }

    public SchriftstueckResponse toDomain(final ResultObject result) {
        final Map<String, List<Object>> referenceValueMap = attributeMapper.toReferenceValueMap(result.attributes());
        return SchriftstueckResponse.builder()
                .id(result.coo())
                .dokumentId(
                        attributeMapper.getTypedSingle(referenceValueMap, SchriftstueckAttribute.DOKUMENT_ID.getSearchReference(), String.class).orElse(null))
                .name(result.name())
                .betreff(attributeMapper.getTypedSingle(referenceValueMap, SchriftstueckAttribute.BETREFF.getSearchReference(), String.class).orElse(null))
                .dateiendung(
                        attributeMapper.getTypedSingle(referenceValueMap, SchriftstueckAttribute.DATEI_ENDUNG.getSearchReference(), String.class).orElse(null))
                .dateigroesse(
                        attributeMapper.getTypedSingle(referenceValueMap, SchriftstueckAttribute.DATEI_GROESSE.getSearchReference(), BigInteger.class)
                                .orElse(null))
                .build();
    }
}
