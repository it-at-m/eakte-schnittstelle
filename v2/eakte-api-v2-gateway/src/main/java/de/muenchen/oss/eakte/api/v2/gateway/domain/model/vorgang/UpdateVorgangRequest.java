package de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang;

import java.util.Map;
import lombok.Builder;

@Builder
public record UpdateVorgangRequest(
        String titel,
        String betreff,
        String hinweis,
        VorgangMedium originalMedium,
        String zugriffsdefinition,
        Map<String, Object> weitereEigenschaften) {
}
