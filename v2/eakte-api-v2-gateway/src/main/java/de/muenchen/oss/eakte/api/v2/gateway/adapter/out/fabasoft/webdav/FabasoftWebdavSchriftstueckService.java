package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.webdav;

import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.mapper.FabasoftRequestContextMapper;
import de.muenchen.oss.eakte.api.v2.gateway.domain.exception.DmsException;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.RequestContext;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.SchriftstueckContent;
import java.net.URI;
import java.util.Map;
import java.util.Optional;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.core.io.InputStreamResource;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;
import org.springframework.web.util.UriComponentsBuilder;

@Component
public class FabasoftWebdavSchriftstueckService {
    private final RestClient restClient;
    private final FabasoftWebdavProperties properties;
    private final FabasoftRequestContextMapper contextMapper;

    public FabasoftWebdavSchriftstueckService(@Qualifier("fscWebdavRestClient") final RestClient restClient,
            final FabasoftWebdavProperties properties, final FabasoftRequestContextMapper contextMapper) {
        this.restClient = restClient;
        this.properties = properties;
        this.contextMapper = contextMapper;
    }

    public Optional<SchriftstueckContent> getContent(final RequestContext context, final String schriftstueckId) {
        final URI uri = contentUri(context, schriftstueckId);
        final ResponseEntity<InputStreamResource> content = restClient.get()
                .uri(uri)
                .headers(headers -> contextMapper.headers(context).forEach(headers::set))
                .exchange((request, response) -> {
                    final int status = response.getStatusCode().value();
                    if (status == HttpStatus.NOT_FOUND.value()) {
                        return null;
                    }
                    if (status < 200 || status >= 300) {
                        throw new DmsException("WebDAV download failed with status %s".formatted(status));
                    }
                    final MediaType contentType = response.getHeaders().getContentType();
                    // FIXME workaround HTML WebDAV Collection page is returned for non existing id or wrong resource type
                    if (contentType != null
                            && (MediaType.TEXT_HTML.isCompatibleWith(contentType)
                                    || MediaType.APPLICATION_XHTML_XML.isCompatibleWith(contentType))) {
                        // TODO also check content?
                        return null;
                    }
                    final ResponseEntity.BodyBuilder builder = ResponseEntity.ok();
                    if (contentType != null) {
                        builder.contentType(contentType);
                    }
                    // RestClient keeps a response with a streaming body open for MVC.
                    return builder.body(new InputStreamResource(response.getBody()));
                });
        return Optional.ofNullable(content).map(response -> SchriftstueckContent.builder()
                .content(response.getBody())
                .contentType(response.getHeaders().getContentType())
                .build());
    }

    private URI contentUri(final RequestContext context, final String schriftstueckId) {
        final URI base = URI.create(properties.getUrl());
        final UriComponentsBuilder builder = UriComponentsBuilder.fromUri(base)
                .pathSegment("[%s]".formatted(schriftstueckId));
        final Map<String, String> queryParameters = contextMapper.queryParameters(context);
        queryParameters.keySet().forEach(key -> builder.queryParam(key, "{%s}".formatted(key)));
        return builder.encode().buildAndExpand(queryParameters).toUri();
    }

}
