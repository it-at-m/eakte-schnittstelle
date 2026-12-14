package de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang;

import jakarta.validation.constraints.NotBlank;
import java.util.Map;
import lombok.Builder;

@Builder
public record CreateVorgangRequest(
        @NotBlank String akteId,
        @NotBlank String titel,
        String betreff,
        String hinweis,
        String dfvId,
        VorgangMedium originalMedium,
        String zugriffsdefinition,
        Map<String, Object> weitereEigenschaften) {
}
