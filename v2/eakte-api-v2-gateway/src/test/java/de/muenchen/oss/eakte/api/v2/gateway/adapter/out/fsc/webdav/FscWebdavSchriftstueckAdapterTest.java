package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fsc.webdav;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.header;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.method;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.requestTo;

import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.FabasoftStelle;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.mapper.FabasoftCommonMapperImpl;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.mapper.FabasoftRequestContextMapper;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.webdav.FabasoftWebdavProperties;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.webdav.FabasoftWebdavSchriftstueckService;
import de.muenchen.oss.eakte.api.v2.gateway.domain.exception.DmsException;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.RequestContext;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.SchriftstueckContent;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.Stelle;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.mock.http.client.MockClientHttpResponse;
import org.springframework.test.web.client.MockRestServiceServer;
import org.springframework.web.client.RestClient;

class FscWebdavSchriftstueckAdapterTest {
    private static final String BASE_URL = "https://example.org/fsc/webdav";
    private static final String ID = "COO.1.2.3";
    private static final String OBJECT_URL = "https://example.org/fsc/webdav/%5BCOO.1.2.3%5D";
    private static final RequestContext CONTEXT = new RequestContext("user", null, null);
    private static final String CONTENT = "content";

    private MockRestServiceServer server;
    private FabasoftWebdavSchriftstueckService adapter;

    @BeforeEach
    void setUp() {
        final RestClient.Builder builder = RestClient.builder();
        server = MockRestServiceServer.bindTo(builder).build();
        final FabasoftWebdavProperties properties = new FabasoftWebdavProperties();
        properties.setUrl(BASE_URL);
        adapter = new FabasoftWebdavSchriftstueckService(builder.build(), properties,
                new FabasoftRequestContextMapper(new FabasoftCommonMapperImpl()));
    }

    @Test
    void givenContent_thenReturnOpenStreamAndSendFscContext() throws IOException {
        final TrackingInputStream body = new TrackingInputStream(CONTENT);
        final RequestContext context = new RequestContext("user", "ou & one", Stelle.SACHBEARBEITUNG);
        server.expect(request -> {
            assertEquals("/fsc/webdav/%5BCOO.1.2.3%5D", request.getURI().getRawPath());
            assertTrue(request.getURI().getRawQuery().contains("gx=ou%20%26%20one"));
            assertTrue(request.getURI().getRawQuery().contains("px=%s".formatted(FabasoftStelle.SACHBEARBEITUNG.getId())));
        })
                .andExpect(method(HttpMethod.GET))
                .andExpect(header("X-FSC-Authenticated-User", "user"))
                .andRespond(request -> {
                    final MockClientHttpResponse response = new MockClientHttpResponse(body, HttpStatus.OK);
                    response.getHeaders().setContentType(MediaType.APPLICATION_PDF);
                    return response;
                });

        final SchriftstueckContent result = adapter.getContent(context, ID).orElseThrow();

        assertEquals(MediaType.APPLICATION_PDF_VALUE, result.contentType());
        assertFalse(body.closed);
        assertEquals(CONTENT.length(), body.available());
        try (InputStream content = result.content().getInputStream()) {
            assertEquals(CONTENT, new String(content.readAllBytes(), StandardCharsets.UTF_8));
        }
        assertTrue(body.closed);
        server.verify();
    }

    @Test
    void givenContentWithoutContentType_thenReturnContentWithoutContentType() throws IOException {
        final TrackingInputStream body = new TrackingInputStream(CONTENT);
        server.expect(requestTo(OBJECT_URL))
                .andRespond(request -> new MockClientHttpResponse(body, HttpStatus.OK));

        final SchriftstueckContent result = adapter.getContent(CONTEXT, ID).orElseThrow();

        assertNull(result.contentType());
        try (InputStream content = result.content().getInputStream()) {
            assertEquals(CONTENT, new String(content.readAllBytes(), StandardCharsets.UTF_8));
        }
        assertTrue(body.closed);
        server.verify();
    }

    @Test
    void givenMissingContent_thenReturnEmptyAndCloseResponse() {
        final TrackingInputStream body = new TrackingInputStream("");
        server.expect(requestTo(OBJECT_URL))
                .andRespond(request -> new MockClientHttpResponse(body, HttpStatus.NOT_FOUND));

        assertTrue(adapter.getContent(CONTEXT, ID).isEmpty());
        assertTrue(body.closed);
        server.verify();
    }

    @Test
    void givenUpstreamFailure_thenThrowAndCloseResponse() {
        final TrackingInputStream body = new TrackingInputStream("");
        server.expect(requestTo(OBJECT_URL))
                .andRespond(request -> new MockClientHttpResponse(body, HttpStatus.INTERNAL_SERVER_ERROR));

        assertThrows(DmsException.class, () -> adapter.getContent(CONTEXT, ID));
        assertTrue(body.closed);
        server.verify();
    }

    private static class TrackingInputStream extends ByteArrayInputStream {
        private boolean closed;

        TrackingInputStream(final String content) {
            super(content.getBytes(StandardCharsets.UTF_8));
        }

        @Override
        public void close() throws IOException {
            closed = true;
            super.close();
        }
    }
}
