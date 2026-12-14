package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft;

import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.AkteAttribute;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.FabasoftObjectType;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.ResultObject;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.mapper.FabasoftAkteMapper;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.service.FabasoftSearchService;
import de.muenchen.oss.eakte.api.v2.gateway.application.port.out.AkteOutPort;
import de.muenchen.oss.eakte.api.v2.gateway.domain.helper.AttributeHelper;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.RequestContext;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.SearchRequest;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.akte.AkteResponse;

import java.util.List;
import java.util.Optional;
import java.util.Set;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

@Service
@RequiredArgsConstructor
public class FabasoftAkteOutAdapter implements AkteOutPort {
    private static final String PARENT_QUERY = ".COOELAK@1.1001:referrednumber = '%s'";

    private final FabasoftSearchService searchService;
    private final FabasoftAkteMapper akteMapper;

    @Override
    public List<AkteResponse> searchBellowAktenplan(final RequestContext context, final String aktenplaneintragId, final SearchRequest request) {
        final String akteParentQuery = FabasoftAktenplanOutAdapter.getParentQuery(aktenplaneintragId);
        final SearchRequest enrichedRequest = request
                .addAttributes(AkteAttribute.getSearchReferences())
                .concatQuery(akteParentQuery);
        final List<ResultObject> result = searchService.searchObject(context, FabasoftObjectType.AKTE, enrichedRequest);
        return akteMapper.toDomain(result);
    }

    @Override
    public List<AkteResponse> search(final RequestContext context, final SearchRequest request) {
        final SearchRequest enrichedRequest = request.addAttributes(AkteAttribute.getSearchReferences());
        final List<ResultObject> result = searchService.searchObject(context, FabasoftObjectType.AKTE, enrichedRequest);
        return akteMapper.toDomain(result);
    }

    @Override
    public Optional<AkteResponse> get(final RequestContext context, final String akteId, final Set<String> attributes) {
        final Set<String> attributesWithDefault = AttributeHelper.combineAttributes(attributes, AkteAttribute.getSearchReferences());
        final Optional<ResultObject> result = searchService.getObject(context, FabasoftObjectType.AKTE, akteId, attributesWithDefault);
        return result.map(akteMapper::toDomain);
    }

    public static String getParentQuery(final String id) {
        if (!StringUtils.hasText(id) || !id.matches(FabasoftObjectType.COO_PATTERN)) {
            throw new IllegalArgumentException("Invalid id: " + id);
        }
        return PARENT_QUERY.formatted(id);
    }
}
