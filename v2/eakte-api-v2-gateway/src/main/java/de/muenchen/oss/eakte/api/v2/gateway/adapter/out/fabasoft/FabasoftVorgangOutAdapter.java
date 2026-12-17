package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft;

import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.FabasoftObjectType;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.GenericWriteObject;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.ResultObject;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.SubFileRequest;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.VorgangAttribute;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.mapper.FabasoftVorgangMapper;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.service.FabasoftAttributeService;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.service.FabasoftSearchService;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.service.FabasoftSubFileService;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.service.FabasoftTransactionService;
import de.muenchen.oss.eakte.api.v2.gateway.application.port.out.VorgangOutPort;
import de.muenchen.oss.eakte.api.v2.gateway.domain.exception.BadInputException;
import de.muenchen.oss.eakte.api.v2.gateway.domain.helper.AttributeHelper;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.RequestContext;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.SearchRequest;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.CreateVorgangRequest;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.UpdateVorgangRequest;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.VorgangResponse;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

@Service
@RequiredArgsConstructor
public class FabasoftVorgangOutAdapter implements VorgangOutPort {
    private static final String PARENT_QUERY = ".COOELAK@1.1001:referrednumber = '%s'";

    private final FabasoftSearchService searchService;
    private final FabasoftSubFileService subFileService;
    private final FabasoftTransactionService transactionService;
    private final FabasoftAttributeService attributeService;
    private final FabasoftVorgangMapper vorgangMapper;

    @Override
    public List<VorgangResponse> search(final RequestContext context, final SearchRequest request) {
        final SearchRequest enrichedRequest = request.addAttributes(VorgangAttribute.getSearchReferences());
        final List<ResultObject> result = searchService.searchObject(context, FabasoftObjectType.VORGANG, enrichedRequest);
        return vorgangMapper.toDomain(result);
    }

    @Override
    public Optional<VorgangResponse> get(final RequestContext context, final String vorgangId, final Set<String> attributes) {
        final Set<String> attributesWithDefault = AttributeHelper.combineAttributes(attributes, VorgangAttribute.getSearchReferences());
        final Optional<ResultObject> result = searchService.getObject(context, FabasoftObjectType.VORGANG, vorgangId, attributesWithDefault);
        return result.map(vorgangMapper::toDomain);
    }

    @Override
    public List<VorgangResponse> searchBellowAkte(final RequestContext context, final String akteId, final SearchRequest request) {
        final String vorgangParentQuery = FabasoftAkteOutAdapter.getParentQuery(akteId);
        final SearchRequest enrichedRequest = request
                .addAttributes(VorgangAttribute.getSearchReferences())
                .concatQuery(vorgangParentQuery);
        final List<ResultObject> result = searchService.searchObject(context, FabasoftObjectType.VORGANG, enrichedRequest);
        return vorgangMapper.toDomain(result);
    }

    @Override
    public String createAkteVorgang(final RequestContext requestContext, final CreateVorgangRequest vorgang) {
        // map und validate request
        final SubFileRequest subFileRequest = vorgangMapper.fromDomain(vorgang);
        // make calls
        return transactionService.execute(requestContext, transaction -> {
            final String vorgangId = subFileService.createSubFile(requestContext, transaction, subFileRequest);
            final GenericWriteObject writeObjectRequest = vorgangMapper.toCreateWriteObject(vorgangId, vorgang);
            attributeService.setAttributes(requestContext, transaction, writeObjectRequest);
            return vorgangId;
        });
    }

    @Override
    public boolean updateVorgang(final RequestContext requestContext, final String vorgangId, final UpdateVorgangRequest vorgang) {
        final GenericWriteObject writeObjectRequest = vorgangMapper.toUpdateWriteObject(vorgangId, vorgang);
        if (writeObjectRequest.isEmpty()) {
            throw new BadInputException("No valid attribute defined in payload");
        }
        attributeService.setAttributes(requestContext, null, writeObjectRequest);
        return true;
    }

    public static String getParentQuery(final String id) {
        if (!StringUtils.hasText(id) || !id.matches(FabasoftObjectType.COO_PATTERN)) {
            throw new IllegalArgumentException("Invalid id: " + id);
        }
        return PARENT_QUERY.formatted(id);
    }
}
