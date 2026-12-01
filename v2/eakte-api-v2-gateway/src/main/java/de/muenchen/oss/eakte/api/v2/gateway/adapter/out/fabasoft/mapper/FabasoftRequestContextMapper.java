package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.mapper;

import de.muenchen.oss.eakte.api.v2.gateway.domain.model.RequestContext;
import java.util.HashMap;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;

@Component
@RequiredArgsConstructor
public class FabasoftRequestContextMapper {
    private final FabasoftCommonMapper stelleMapper;

    public Map<String, String> headers(final RequestContext context) {
        if (context.impersonationUser() == null) {
            return Map.of();
        }
        return Map.of("X-FSC-Authenticated-User", context.impersonationUser());
    }

    public Map<String, String> queryParameters(final RequestContext context) {
        final Map<String, String> params = new HashMap<>();
        if (context.impersonationUser() != null) {
            if (context.stelle() != null) {
                params.put("px", stelleMapper.fromDomain(context.stelle()).getId());
            }
            if (StringUtils.hasText(context.organisationseinheit())) {
                params.put("gx", context.organisationseinheit());
            }
        }
        return params;
    }
}
