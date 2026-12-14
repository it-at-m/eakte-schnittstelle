package de.muenchen.oss.eakte.api.v2.gateway.e2e;

import static de.muenchen.oss.eakte.api.v2.gateway.TestConstants.SPRING_TEST_PROFILE;
import static de.muenchen.oss.eakte.api.v2.gateway.TestSecurityConfiguration.USER;
import static de.muenchen.oss.eakte.api.v2.gateway.TestSecurityConfiguration.USER_IMPERSONATE;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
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
public class AkteE2eTest extends AkteE2eSupport {

    @Autowired
    private MockMvc mockMvc;

    @Nested
    class SearchAkteBelowAktenplan {
        @Test
        void givenAuthenticatedRequest_thenReturnAkteAndForwardSoapRequest() throws Exception {
            stubAktenplanAkteResponse();

            mockMvc.perform(get("/api/v2/aktenplaneintraege/COO.1.2.3/akten")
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
                    .andExpect(jsonPath("$.elemente[0].aktenplaneintragId").value("subjectArea-id"));

            verifySearchRequest(".ELAKGOV@1.1001:apentry = 'COO.1.2.3'", "custom.attribute", true);
        }

        @Test
        void givenNoAuthentication_thenRejectRequest() throws Exception {
            mockMvc.perform(get("/api/v2/aktenplaneintraege/COO.1.2.3/akten"))
                    .andExpect(status().isUnauthorized());
        }
    }

    @Nested
    class GetAkten {
        @Test
        void givenAuthenticatedRequest_thenReturnAktenAndForwardSoapRequest() throws Exception {
            stubAkteResponse();

            mockMvc.perform(get("/api/v2/akten")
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
                    .andExpect(jsonPath("$.elemente[0].aktenplaneintragId").value("subjectArea-id"))
                    .andExpect(jsonPath("$.elemente[0].name").value("name"))
                    .andExpect(jsonPath("$.elemente[0].titel").value("titel"))
                    .andExpect(jsonPath("$.elemente[0].betreff").value("subject"))
                    .andExpect(jsonPath("$.elemente[0].zugriffsdefinition")
                            .value("Standard Zugriffsdefinition für Dokumente"))
                    .andExpect(jsonPath("$.elemente[0].zugriffsdefinitionVorgang").value("Zugriffsdefinition zur Vorgangsbearbeitung"))
                    .andExpect(jsonPath("$.elemente[0].weitereEigenschaften[?(@.reference=='custom.attribute')].value")
                            .value("custom-value"));

            verifySearchRequest("where query", "custom.attribute", true);
        }

        @Test
        void givenNoClientAttributes_thenLoadDfVAttributesAndSearchAkten() throws Exception {
            stubDfVAndAkteResponse();

            mockMvc.perform(get("/api/v2/akten")
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .queryParam("bedingungen", "where query"))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.anzahl").value(1))
                    .andExpect(jsonPath("$.elemente[0].weitereEigenschaften[?(@.reference=='custom.attribute')].value")
                            .value("custom-value"));

            verifySearchRequest("availabledefinitions is not null", "fullreference", false);
            verifySearchRequest("where query", AkteE2eSupport.DFV_ATTRIBUTE, false);
        }

        @Test
        void givenNoAuthentication_thenRejectRequest() throws Exception {
            mockMvc.perform(get("/api/v2/akten").queryParam("bedingungen", "where query"))
                    .andExpect(status().isUnauthorized());
        }

        @Test
        void givenImpersonationHeaderButNoRole_thenRejectRequest() throws Exception {
            mockMvc.perform(get("/api/v2/akten")
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .header("EAkte-Login-Name", "login")
                    .queryParam("bedingungen", "where query"))
                    .andExpect(status().isForbidden());
        }

        @Test
        void givenFabasoftFailure_thenReturnServerError() throws Exception {
            stubSoapFailure();

            mockMvc.perform(get("/api/v2/akten")
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .queryParam("bedingungen", "where query")
                    .queryParam("eigenschaften", "custom.attribute"))
                    .andExpect(status().isInternalServerError());
        }
    }

    @Nested
    class GetAkte {
        @Test
        void givenAuthenticatedRequest_thenReturnAkteAndForwardSoapRequest() throws Exception {
            stubGetAkteResponse();

            mockMvc.perform(get("/api/v2/akten/COO.1.2.3")
                    .header("Authorization", "Bearer %s".formatted(USER_IMPERSONATE))
                    .header("EAkte-Login-Name", "login")
                    .header("EAkte-Stelle", "Sachbearbeitung")
                    .header("EAkte-Organisationseinheit", "ou")
                    .queryParam("eigenschaften", "custom.attribute"))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.id").value("COO.1.2.3"))
                    .andExpect(jsonPath("$.aktenplaneintragId").value("subjectArea-id"))
                    .andExpect(jsonPath("$.name").value("name"))
                    .andExpect(jsonPath("$.titel").value("titel"))
                    .andExpect(jsonPath("$.betreff").value("subject"))
                    .andExpect(jsonPath("$.zugriffsdefinition").value("Standard Zugriffsdefinition für Dokumente"))
                    .andExpect(jsonPath("$.zugriffsdefinitionVorgang").value("Zugriffsdefinition zur Vorgangsbearbeitung"))
                    .andExpect(jsonPath("$.weitereEigenschaften[?(@.reference=='custom.attribute')].value")
                            .value("custom-value"));

            verifySearchRequest("COOSYSTEM@1.1:objaddress", "custom.attribute", true);
        }

        @Test
        void givenUnknownAkteId_thenReturnNotFound() throws Exception {
            stubGetAkteNotFoundResponse();

            mockMvc.perform(get("/api/v2/akten/COO.1.2.3")
                    .header("Authorization", "Bearer %s".formatted(USER))
                    .queryParam("eigenschaften", "custom.attribute"))
                    .andExpect(status().isNotFound());
        }

        @Test
        void givenNoAuthentication_thenRejectRequest() throws Exception {
            mockMvc.perform(get("/api/v2/akten/COO.1.2.3"))
                    .andExpect(status().isUnauthorized());
        }
    }

}
