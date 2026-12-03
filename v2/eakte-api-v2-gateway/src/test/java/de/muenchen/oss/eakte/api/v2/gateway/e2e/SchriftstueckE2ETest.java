package de.muenchen.oss.eakte.api.v2.gateway.e2e;

import static com.github.tomakehurst.wiremock.client.WireMock.aResponse;
import static com.github.tomakehurst.wiremock.client.WireMock.equalTo;
import static com.github.tomakehurst.wiremock.client.WireMock.getRequestedFor;
import static com.github.tomakehurst.wiremock.client.WireMock.postRequestedFor;
import static com.github.tomakehurst.wiremock.client.WireMock.urlEqualTo;
import static com.github.tomakehurst.wiremock.client.WireMock.urlPathEqualTo;
import static de.muenchen.oss.eakte.api.v2.gateway.TestConstants.SPRING_TEST_PROFILE;
import static de.muenchen.oss.eakte.api.v2.gateway.TestSecurityConfiguration.USER;
import static de.muenchen.oss.eakte.api.v2.gateway.TestSecurityConfiguration.USER_IMPERSONATE;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.github.tomakehurst.wiremock.client.WireMock;
import de.muenchen.oss.eakte.api.v2.gateway.EAkteApiV2Gateway;
import de.muenchen.oss.eakte.api.v2.gateway.TestSecurityConfiguration;
import java.nio.charset.StandardCharsets;
import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.context.annotation.Import;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;

@SpringBootTest(classes = EAkteApiV2Gateway.class)
@AutoConfigureMockMvc
@ActiveProfiles(SPRING_TEST_PROFILE)
@Import(TestSecurityConfiguration.class)
class SchriftstueckE2ETest extends SchriftstueckE2eSupport {
    @Autowired
    private MockMvc mockMvc;

    @Nested
    class SearchDokumentSchriftstuecke {
        @Test
        void givenAuthenticatedRequest_thenReturnSchriftstueckeAndForwardSoapRequest() throws Exception {
            stubSchriftstueckSearchResponse();

            mockMvc.perform(get("/api/v2/dokumente/COO.1.2.3/schriftstuecke")
                    .header("Authorization", "Bearer %s".formatted(USER_IMPERSONATE))
                    .header("EAkte-Login-Name", "login")
                    .header("EAkte-Stelle", "Sachbearbeitung")
                    .header("EAkte-Organisationseinheit", "ou")
                    .queryParam("limit", "123")
                    .queryParam("bedingungen", "document query"))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.anzahl").value(1))
                    .andExpect(jsonPath("$.elemente[0].id").value("COO.4.5.6"))
                    .andExpect(jsonPath("$.elemente[0].dokumentId").value("COO.1.2.3"))
                    .andExpect(jsonPath("$.elemente[0].name").value("name"))
                    .andExpect(jsonPath("$.elemente[0].betreff").value("subject"))
                    .andExpect(jsonPath("$.elemente[0].dateiendung").value("pdf"))
                    .andExpect(jsonPath("$.elemente[0].dateigroesse").value(1234));

            verifySearchRequest("document query", "COOELAK@1.1001:referrednumber", true);
            wireMock.verify(1, postRequestedFor(urlPathEqualTo("/")));
        }

        @Test
        void givenNoAuthentication_thenRejectRequest() throws Exception {
            mockMvc.perform(get("/api/v2/dokumente/COO.1.2.3/schriftstuecke"))
                    .andExpect(status().isUnauthorized());
        }

        @Test
        void givenImpersonationHeaderButNoRole_thenRejectRequest() throws Exception {
            mockMvc.perform(get("/api/v2/dokumente/COO.1.2.3/schriftstuecke")
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .header("EAkte-Login-Name", "login"))
                    .andExpect(status().isForbidden());
        }

        @Test
        void givenFabasoftFailure_thenReturnServerError() throws Exception {
            stubSoapFailure();

            mockMvc.perform(get("/api/v2/dokumente/COO.1.2.3/schriftstuecke")
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .queryParam("bedingungen", "where query")
                    .queryParam("eigenschaften", "custom.attribute"))
                    .andExpect(status().isInternalServerError());
        }
    }

    @Nested
    class GetSchriftstueck {
        @Test
        void givenAuthenticatedRequest_thenReturnSchriftstueckAndForwardSoapRequest() throws Exception {
            stubGetSchriftstueckResponse();

            mockMvc.perform(get("/api/v2/schriftstuecke/COO.4.5.6")
                    .header("Authorization", "Bearer %s".formatted(USER_IMPERSONATE))
                    .header("EAkte-Login-Name", "login")
                    .header("EAkte-Stelle", "Sachbearbeitung")
                    .header("EAkte-Organisationseinheit", "ou"))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.id").value("COO.4.5.6"))
                    .andExpect(jsonPath("$.dokumentId").value("COO.1.2.3"))
                    .andExpect(jsonPath("$.name").value("name"))
                    .andExpect(jsonPath("$.betreff").value("subject"))
                    .andExpect(jsonPath("$.dateiendung").value("pdf"))
                    .andExpect(jsonPath("$.dateigroesse").value(1234));

            verifySearchRequest("COOSYSTEM@1.1:objaddress", "COOELAK@1.1001:referrednumber", true);
        }

        @Test
        void givenUnknownSchriftstueckId_thenReturnNotFound() throws Exception {
            stubGetSchriftstueckNotFoundResponse();

            mockMvc.perform(get("/api/v2/schriftstuecke/COO.4.5.6")
                    .header("Authorization", "Bearer %s".formatted(USER)))
                    .andExpect(status().isNotFound());
        }

        @Test
        void givenNoAuthentication_thenRejectRequest() throws Exception {
            mockMvc.perform(get("/api/v2/schriftstuecke/COO.4.5.6"))
                    .andExpect(status().isUnauthorized());
        }
    }

    @Nested
    class GetSchriftstueckInhalt {
        private static final String SCHRIFTSTUECK_ID = "COO.4.5.6";
        private static final String WEBDAV_PATH = "/fsc/webdav/%5BCOO.4.5.6%5D";
        private static final byte[] CONTENT_BYTES = "%PDF-1.7 test content".getBytes(StandardCharsets.UTF_8);

        @Test
        void givenAuthenticatedRequest_thenReturnStreamedContentAndHeaders() throws Exception {
            wireMock.stubFor(WireMock.get(urlPathEqualTo(WEBDAV_PATH))
                    .willReturn(aResponse()
                            .withStatus(200)
                            .withHeader("Content-Type", MediaType.APPLICATION_PDF_VALUE)
                            .withBody(CONTENT_BYTES)));

            mockMvc.perform(get("/api/v2/schriftstuecke/%s/dateiinhalt".formatted(SCHRIFTSTUECK_ID))
                    .header("Authorization", "Bearer %s".formatted(USER)))
                    .andExpect(status().isOk())
                    .andExpect(content().contentType(MediaType.APPLICATION_PDF))
                    .andExpect(header().string(HttpHeaders.CONTENT_DISPOSITION, "attachment"))
                    .andExpect(content().bytes(CONTENT_BYTES));

            wireMock.verify(getRequestedFor(urlEqualTo(WEBDAV_PATH))
                    .withHeader("X-FSC-Authenticated-User", equalTo(USER)));
        }

        @Test
        void givenContentWithoutContentType_thenReturnBinaryContentType() throws Exception {
            wireMock.stubFor(WireMock.get(urlPathEqualTo(WEBDAV_PATH))
                    .willReturn(aResponse()
                            .withStatus(200)
                            .withBody(CONTENT_BYTES)));

            mockMvc.perform(get("/api/v2/schriftstuecke/%s/dateiinhalt".formatted(SCHRIFTSTUECK_ID))
                    .header("Authorization", "Bearer %s".formatted(USER)))
                    .andExpect(status().isOk())
                    .andExpect(content().contentType(MediaType.APPLICATION_OCTET_STREAM))
                    .andExpect(content().bytes(CONTENT_BYTES));
        }

        @Test
        void givenWebdavCollectionPage_thenReturnNotFound() throws Exception {
            wireMock.stubFor(WireMock.get(urlPathEqualTo(WEBDAV_PATH))
                    .willReturn(aResponse()
                            .withStatus(200)
                            .withHeader("Content-Type", MediaType.TEXT_HTML_VALUE)
                            .withBody("\uFEFF<!DOCTYPE HTML PUBLIC \"-//W3C//DTD HTML 3.2 Final//EN\"><html>WebDAV Collection</html>")));

            mockMvc.perform(get("/api/v2/schriftstuecke/%s/dateiinhalt".formatted(SCHRIFTSTUECK_ID))
                    .header("Authorization", "Bearer %s".formatted(USER)))
                    .andExpect(status().isNotFound());

            wireMock.verify(getRequestedFor(urlEqualTo(WEBDAV_PATH)));
        }

        @Test
        void givenUnknownSchriftstueckId_thenReturnNotFound() throws Exception {
            wireMock.stubFor(WireMock.get(urlPathEqualTo(WEBDAV_PATH))
                    .willReturn(aResponse().withStatus(404)));

            mockMvc.perform(get("/api/v2/schriftstuecke/%s/dateiinhalt".formatted(SCHRIFTSTUECK_ID))
                    .header("Authorization", "Bearer %s".formatted(USER)))
                    .andExpect(status().isNotFound());

            wireMock.verify(getRequestedFor(urlEqualTo(WEBDAV_PATH)));
        }

        @Test
        void givenNoAuthentication_thenRejectRequest() throws Exception {
            mockMvc.perform(get("/api/v2/schriftstuecke/%s/dateiinhalt".formatted(SCHRIFTSTUECK_ID)))
                    .andExpect(status().isUnauthorized());
        }
    }
}
