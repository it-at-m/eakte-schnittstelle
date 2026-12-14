package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.mapper;

import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.GenericWriteObject;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.ResultObject;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.SubFileRequest;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.VorgangAttribute;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.CreateVorgangRequest;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.UpdateVorgangRequest;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.VorgangMedium;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.VorgangResponse;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.VorgangStatus;
import java.math.BigInteger;
import java.util.List;
import java.util.Map;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.springframework.beans.factory.annotation.Autowired;

@Mapper
public abstract class FabasoftVorgangMapper {
    private FabasoftAttributeMapper attributeMapper;
    private DefaultAttributeMapper defaultAttributeMapper;

    @Autowired
    public void setDefaultAttributeMapper(final FabasoftAttributeMapper attributeMapper,
            final DefaultAttributeMapper defaultAttributeMapper) {
        this.attributeMapper = attributeMapper;
        this.defaultAttributeMapper = defaultAttributeMapper;
    }

    @Mapping(source = "akteId", target = "referredId")
    @Mapping(target = "type", constant = "VORGANG")
    public abstract SubFileRequest fromDomain(CreateVorgangRequest request);

    public GenericWriteObject toCreateWriteObject(final String vorgangId, final CreateVorgangRequest request) {
        final GenericWriteObject writeObject = new GenericWriteObject(vorgangId);
        if (request.originalMedium() != null) {
            writeObject.setEnum(VorgangAttribute.ORIGINAL_MEDIUM, mapOriginalMedium(request.originalMedium()));
        }
        if (request.zugriffsdefinition() != null) {
            writeObject.setObject(VorgangAttribute.ZUGRIFFSDEFINITION, defaultAttributeMapper.zugriffsdefinitionToId(request.zugriffsdefinition()));
        }
        if (request.hinweis() != null) {
            writeObject.setString(VorgangAttribute.HINWEIS, request.hinweis());
        }
        // TODO dfv
        return writeObject;
    }

    public GenericWriteObject toUpdateWriteObject(final String vorgangId, final UpdateVorgangRequest request) {
        final GenericWriteObject writeObject = new GenericWriteObject(vorgangId);
        if (request.titel() != null) {
            writeObject.setMlNameDe(request.titel());
        }
        if (request.betreff() != null) {
            writeObject.setStringListAsString(VorgangAttribute.BETREFF, request.betreff());
        }
        if (request.originalMedium() != null) {
            writeObject.setEnum(VorgangAttribute.ORIGINAL_MEDIUM, mapOriginalMedium(request.originalMedium()));
        }
        if (request.zugriffsdefinition() != null) {
            writeObject.setObject(VorgangAttribute.ZUGRIFFSDEFINITION, defaultAttributeMapper.zugriffsdefinitionToId(request.zugriffsdefinition()));
        }
        if (request.hinweis() != null) {
            writeObject.setString(VorgangAttribute.HINWEIS, request.hinweis());
        }
        // TODO dfv
        return writeObject;
    }

    public List<VorgangResponse> toDomain(final List<ResultObject> results) {
        return results.stream().map(this::toDomain).toList();
    }

    public VorgangResponse toDomain(final ResultObject result) {
        final Map<String, List<Object>> referenceValueMap = attributeMapper.toReferenceValueMap(result.attributes());
        return VorgangResponse.builder()
                .id(result.coo())
                .akteId(attributeMapper.getTypedSingle(referenceValueMap, VorgangAttribute.AKTE_ID.getSearchReference(), String.class).orElse(null))
                .name(result.name())
                .titel(attributeMapper.getTypedSingle(referenceValueMap, VorgangAttribute.TITEL_STRING.getSearchReference(), String.class).orElseThrow())
                .betreff(attributeMapper.getTypedSingle(referenceValueMap, VorgangAttribute.BETREFF.getSearchReference(), String.class).orElse(null))
                .hinweis(attributeMapper.getTypedSingle(referenceValueMap, VorgangAttribute.HINWEIS.getSearchReference(), String.class).orElse(null))
                .originalMedium(mapMedium(referenceValueMap))
                .status(mapStatus(referenceValueMap))
                .bearbeitungsstatus(
                        attributeMapper.getTypedSingle(referenceValueMap, VorgangAttribute.BEARBEITUNGSSTATUS_NAME.getSearchReference(), String.class)
                                .orElseThrow())
                .zugriffsdefinition(
                        defaultAttributeMapper.zugriffsdefinitionToText(
                                attributeMapper.getTypedSingle(referenceValueMap, VorgangAttribute.ZUGRIFFSDEFINITION.getSearchReference(), String.class)
                                        .orElse(null)))
                .weitereEigenschaften(attributeMapper.toDomain(result.attributes(), VorgangAttribute.getSearchReferences()))
                .build();
    }

    private BigInteger mapOriginalMedium(final VorgangMedium vorgangMedium) {
        return switch (vorgangMedium) {
        case ELEKTRONISCH -> BigInteger.valueOf(1);
        case PAPIER -> BigInteger.valueOf(2);
        case HYBRID -> BigInteger.valueOf(3);
        };
    }

    protected VorgangMedium mapMedium(final Map<String, List<Object>> referenceValueMap) {
        final BigInteger mediumValue = attributeMapper
                .getTypedSingle(referenceValueMap, VorgangAttribute.ORIGINAL_MEDIUM.getSearchReference(), BigInteger.class)
                .orElseThrow();
        return switch (mediumValue.intValue()) {
        case 1 -> VorgangMedium.ELEKTRONISCH;
        case 2 -> VorgangMedium.PAPIER;
        case 3 -> VorgangMedium.HYBRID;
        default -> throw new IllegalStateException("Unexpected value: " + mediumValue.intValue());
        };
    }

    protected VorgangStatus mapStatus(final Map<String, List<Object>> referenceValueMap) {
        final BigInteger statusCode = attributeMapper.getTypedSingle(referenceValueMap, VorgangAttribute.STATUS.getSearchReference(), BigInteger.class)
                .orElseThrow();
        return switch (statusCode.intValue()) {
        case 10 -> VorgangStatus.IN_BEARBEITUNG;
        case 20 -> VorgangStatus.SUSPENDIERT;
        case 30 -> VorgangStatus.ABGESCHLOSSEN;
        case 40 -> VorgangStatus.STORNIERT;
        case 50 -> VorgangStatus.ARCHIVIERT;
        default -> throw new IllegalStateException("Unexpected value: " + statusCode.intValue());
        };
    }
}
