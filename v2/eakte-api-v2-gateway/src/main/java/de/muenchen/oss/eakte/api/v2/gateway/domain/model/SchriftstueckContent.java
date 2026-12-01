package de.muenchen.oss.eakte.api.v2.gateway.domain.model;

import lombok.Builder;
import org.springframework.core.io.Resource;

@Builder
public record SchriftstueckContent(Resource content, String contentType) {
}
