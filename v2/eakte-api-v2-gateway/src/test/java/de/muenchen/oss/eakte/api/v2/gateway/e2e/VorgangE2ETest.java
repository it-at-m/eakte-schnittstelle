package de.muenchen.oss.eakte.api.v2.gateway.e2e;

import static de.muenchen.oss.eakte.api.v2.gateway.TestConstants.SPRING_TEST_PROFILE;
import static de.muenchen.oss.eakte.api.v2.gateway.TestSecurityConfiguration.USER;
import static de.muenchen.oss.eakte.api.v2.gateway.TestSecurityConfiguration.USER_IMPERSONATE;
import static org.springframework.http.MediaType.APPLICATION_JSON;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import de.muenchen.oss.eakte.api.v2.gateway.EAkteApiV2Gateway;
import de.muenchen.oss.eakte.api.v2.gateway.TestSecurityConfiguration;
import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.context.annotation.Import;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;

@SpringBootTest(classes = EAkteApiV2Gateway.class)
@AutoConfigureMockMvc
@ActiveProfiles(SPRING_TEST_PROFILE)
@Import(TestSecurityConfiguration.class)
class VorgangE2ETest extends VorgangE2eSupport {

    @Autowired
    private MockMvc mockMvc;

    @Nested
    class GetVorgaenge {
        @Test
        void givenAuthenticatedRequest_thenReturnVorgaengeAndForwardSoapRequest() throws Exception {
            stubVorgangResponse();

            mockMvc.perform(get("/api/v2/vorgaenge")
                    .header("Authorization", "Bearer %s".formatted(USER_IMPERSONATE))
                    .header("EAkte-Login-Name", "login")
                    .header("EAkte-Stelle", "Sachbearbeitung")
                    .header("EAkte-Organisationseinheit", "ou")
                    .queryParam("limit", "123")
                    .queryParam("bedingungen", "where query")
                    .queryParam("eigenschaften", "custom.attribute"))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.anzahl").value(1))
                    .andExpect(jsonPath("$.elemente[0].id").value("COO.1.2.3"))
                    .andExpect(jsonPath("$.elemente[0].akteId").value("file-id"))
                    .andExpect(jsonPath("$.elemente[0].name").value("name"))
                    .andExpect(jsonPath("$.elemente[0].titel").value("titel"))
                    .andExpect(jsonPath("$.elemente[0].betreff").value("subject"))
                    .andExpect(jsonPath("$.elemente[0].hinweis").value("note"))
                    .andExpect(jsonPath("$.elemente[0].originalMedium").value("elektronisch"))
                    .andExpect(jsonPath("$.elemente[0].status").value("In Bearbeitung"))
                    .andExpect(jsonPath("$.elemente[0].bearbeitungsstatus").value("processing"))
                    .andExpect(jsonPath("$.elemente[0].zugriffsdefinition")
                            .value("Standard Zugriffsdefinition für Dokumente"))
                    .andExpect(jsonPath("$.elemente[0].weitereEigenschaften[?(@.reference=='custom.attribute')].value")
                            .value("custom-value"));

            verifySearchRequest("where query", "custom.attribute", true);
        }

        @Test
        void givenNoClientAttributes_thenLoadDfVAttributesAndSearchVorgaenge() throws Exception {
            stubDfVAndVorgangResponse();

            mockMvc.perform(get("/api/v2/vorgaenge")
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .queryParam("bedingungen", "where query"))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.anzahl").value(1))
                    .andExpect(jsonPath("$.elemente[0].weitereEigenschaften[?(@.reference=='custom.attribute')].value")
                            .value("custom-value"));

            verifySearchRequest("availabledefinitions is not null", "fullreference", false);
            verifySearchRequest("where query", VorgangE2eSupport.DFV_ATTRIBUTE, false);
        }

        @Test
        void givenNoAuthentication_thenRejectRequest() throws Exception {
            mockMvc.perform(get("/api/v2/vorgaenge").queryParam("bedingungen", "where query"))
                    .andExpect(status().isUnauthorized());
        }

        @Test
        void givenImpersonationHeaderButNoRole_thenRejectRequest() throws Exception {
            mockMvc.perform(get("/api/v2/vorgaenge")
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .header("EAkte-Login-Name", "login")
                    .queryParam("bedingungen", "where query"))
                    .andExpect(status().isForbidden());
        }

        @Test
        void givenFabasoftFailure_thenReturnServerError() throws Exception {
            stubSoapFailure();

            mockMvc.perform(get("/api/v2/vorgaenge")
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .queryParam("bedingungen", "where query")
                    .queryParam("eigenschaften", "custom.attribute"))
                    .andExpect(status().isInternalServerError());
        }
    }

    @Nested
    class GetVorgang {
        @Test
        void givenAuthenticatedRequest_thenReturnVorgangAndForwardSoapRequest() throws Exception {
            stubGetVorgangResponse();

            mockMvc.perform(get("/api/v2/vorgaenge/COO.1.2.3")
                    .header("Authorization", "Bearer %s".formatted(USER_IMPERSONATE))
                    .header("EAkte-Login-Name", "login")
                    .header("EAkte-Stelle", "Sachbearbeitung")
                    .header("EAkte-Organisationseinheit", "ou")
                    .queryParam("eigenschaften", "custom.attribute"))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.id").value("COO.1.2.3"))
                    .andExpect(jsonPath("$.name").value("name"))
                    .andExpect(jsonPath("$.titel").value("titel"))
                    .andExpect(jsonPath("$.betreff").value("subject"))
                    .andExpect(jsonPath("$.hinweis").value("note"))
                    .andExpect(jsonPath("$.originalMedium").value("elektronisch"))
                    .andExpect(jsonPath("$.status").value("In Bearbeitung"))
                    .andExpect(jsonPath("$.bearbeitungsstatus").value("processing"))
                    .andExpect(jsonPath("$.zugriffsdefinition")
                            .value("Standard Zugriffsdefinition für Dokumente"))
                    .andExpect(jsonPath("$.weitereEigenschaften[?(@.reference=='custom.attribute')].value")
                            .value("custom-value"));

            verifySearchRequest("COOSYSTEM@1.1:objaddress", "custom.attribute", true);
        }

        @Test
        void givenUnknownVorgangId_thenReturnNotFound() throws Exception {
            stubGetVorgangNotFoundResponse();

            mockMvc.perform(get("/api/v2/vorgaenge/COO.1.2.3")
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .queryParam("eigenschaften", "custom.attribute"))
                    .andExpect(status().isNotFound());
        }

        @Test
        void givenNoAuthentication_thenRejectRequest() throws Exception {
            mockMvc.perform(get("/api/v2/vorgaenge/COO.1.2.3"))
                    .andExpect(status().isUnauthorized());
        }
    }

    @Nested
    class PatchVorgang {
        private static final String VORGANG_ID = "COO.1.2.3";
        private static final String UPDATED_TITEL = "updated title";
        private static final String UPDATED_BETREFF = "updated subject";
        private static final String UPDATED_HINWEIS = "updated note";
        private static final String PATCH_BODY = """
                {
                  "titel": "%s",
                  "betreff": "%s",
                  "hinweis": "%s"
                }
                """.formatted(UPDATED_TITEL, UPDATED_BETREFF, UPDATED_HINWEIS);

        @Test
        void givenAuthenticatedRequest_thenUpdateVorgangAndReturnVorgang() throws Exception {
            stubUpdateVorgangResponse();

            mockMvc.perform(patch("/api/v2/vorgaenge/%s".formatted(VORGANG_ID))
                    .header("Authorization", "Bearer %s".formatted(USER_IMPERSONATE))
                    .header("EAkte-Login-Name", "login")
                    .header("EAkte-Stelle", "Sachbearbeitung")
                    .header("EAkte-Organisationseinheit", "ou")
                    .contentType(APPLICATION_JSON)
                    .content(PATCH_BODY))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.id").value(VORGANG_ID))
                    .andExpect(jsonPath("$.titel").value("titel"))
                    .andExpect(jsonPath("$.betreff").value("subject"))
                    .andExpect(jsonPath("$.hinweis").value("note"));

            verifyUpdateVorgangRequest(VORGANG_ID, UPDATED_TITEL, UPDATED_BETREFF, UPDATED_HINWEIS, true);
            verifySearchRequest("availabledefinitions is not null", "fullreference", true);
            verifySearchRequest("COOSYSTEM@1.1:objaddress", DFV_ATTRIBUTE, true);
        }

        @Test
        void givenUnknownVorgangId_thenReturnNotFound() throws Exception {
            stubUpdateVorgangNotFoundResponse();

            mockMvc.perform(patch("/api/v2/vorgaenge/%s".formatted(VORGANG_ID))
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .contentType(APPLICATION_JSON)
                    .content(PATCH_BODY))
                    .andExpect(status().isNotFound());
        }

        @Test
        void givenNoAuthentication_thenRejectRequest() throws Exception {
            mockMvc.perform(patch("/api/v2/vorgaenge/%s".formatted(VORGANG_ID))
                    .contentType(APPLICATION_JSON)
                    .content(PATCH_BODY))
                    .andExpect(status().isForbidden());
        }

        @Test
        void givenImpersonationHeaderButNoRole_thenRejectRequest() throws Exception {
            mockMvc.perform(patch("/api/v2/vorgaenge/%s".formatted(VORGANG_ID))
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .header("EAkte-Login-Name", "login")
                    .contentType(APPLICATION_JSON)
                    .content(PATCH_BODY))
                    .andExpect(status().isForbidden());
        }

        @Test
        void givenFabasoftFailure_thenReturnServerError() throws Exception {
            stubSoapFailure();

            mockMvc.perform(patch("/api/v2/vorgaenge/%s".formatted(VORGANG_ID))
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .contentType(APPLICATION_JSON)
                    .content(PATCH_BODY))
                    .andExpect(status().isInternalServerError());
        }

        @Test
        void givenEmptyPayload_thenReturnBadRequest() throws Exception {
            mockMvc.perform(patch("/api/v2/vorgaenge/%s".formatted(VORGANG_ID))
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .contentType(APPLICATION_JSON)
                    .content("{}"))
                    .andExpect(status().isBadRequest());
        }
    }

    @Nested
    class SearchVorgaengeBelowAkte {
        @Test
        void givenAuthenticatedRequest_thenReturnVorgaengeAndForwardSoapRequest() throws Exception {
            stubAkteVorgaengeResponse();

            mockMvc.perform(get("/api/v2/akten/COO.1.2.3/vorgaenge")
                    .header("Authorization", "Bearer %s".formatted(USER_IMPERSONATE))
                    .header("EAkte-Login-Name", "login")
                    .header("EAkte-Stelle", "Sachbearbeitung")
                    .header("EAkte-Organisationseinheit", "ou")
                    .queryParam("limit", "123")
                    .queryParam("bedingungen", "where query")
                    .queryParam("eigenschaften", "custom.attribute"))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.anzahl").value(1))
                    .andExpect(jsonPath("$.elemente[0].id").value("COO.1.2.3"))
                    .andExpect(jsonPath("$.elemente[0].akteId").value("file-id"))
                    .andExpect(jsonPath("$.elemente[0].hinweis").value("note"));

            verifySearchRequest(".COOELAK@1.1001:referrednumber = 'COO.1.2.3'", "custom.attribute", true);
        }

        @Test
        void givenNoAuthentication_thenRejectRequest() throws Exception {
            mockMvc.perform(get("/api/v2/akten/COO.1.2.3/vorgaenge"))
                    .andExpect(status().isUnauthorized());
        }
    }

    @Nested
    class CreateVorgang {
        @Test
        void givenAuthenticatedRequest_thenCreateVorgangAndReturnId() throws Exception {
            stubCreateVorgangResponse();

            mockMvc.perform(post("/api/v2/akten/akte-id/vorgaenge")
                    .header("Authorization", "Bearer %s".formatted(USER_IMPERSONATE))
                    .header("EAkte-Login-Name", "login")
                    .header("EAkte-Stelle", "Sachbearbeitung")
                    .header("EAkte-Organisationseinheit", "ou")
                    .contentType(APPLICATION_JSON)
                    .content("""
                            {
                              "titel": "titel",
                              "betreff": "subject",
                              "hinweis": "note",
                              "dfvId": "dfv-id",
                              "originalMedium": "papier",
                              "zugriffsdefinition": "Standard Zugriffsdefinition für Dokumente"
                            }
                            """))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.id").value("COO.1.2.3"));

            verifyCreateVorgangRequest("akte-id", "titel", "subject", "dfv-id", true);
        }

        @Test
        void givenNoAuthentication_thenRejectRequest() throws Exception {
            mockMvc.perform(post("/api/v2/akten/akte-id/vorgaenge")
                    .contentType(APPLICATION_JSON)
                    .content("{\"titel\":\"titel\",\"betreff\":\"subject\"}"))
                    .andExpect(status().isForbidden());
        }

        @Test
        void givenFabasoftFailure_thenReturnServerError() throws Exception {
            stubSoapFailure();

            mockMvc.perform(post("/api/v2/akten/akte-id/vorgaenge")
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .contentType(APPLICATION_JSON)
                    .content("""
                            {
                              "titel": "name",
                              "betreff": "subject",
                              "hinweis": "note",
                              "dfvId": "dfv-id",
                              "originalMedium": "papier",
                              "zugriffsdefinition": "Standard Zugriffsdefinition für Dokumente"
                            }
                            """))
                    .andExpect(status().isInternalServerError());
        }
    }

}
