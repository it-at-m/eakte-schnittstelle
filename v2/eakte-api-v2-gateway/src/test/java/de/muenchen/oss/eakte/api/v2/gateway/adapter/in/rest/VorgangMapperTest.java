package de.muenchen.oss.eakte.api.v2.gateway.adapter.in.rest;

import static org.junit.jupiter.api.Assertions.assertEquals;

import de.muenchen.oss.eakte.api.v2.gateway.domain.model.Attribute;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.CreateVorgangRequest;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.UpdateVorgangRequest;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.VorgangMedium;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.VorgangResponse;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.VorgangStatus;
import de.muenchen.oss.eakte.schnittstelle.rest_v2.server_stubs.model.CreateVorgang;
import de.muenchen.oss.eakte.schnittstelle.rest_v2.server_stubs.model.PatchVorgang;
import de.muenchen.oss.eakte.schnittstelle.rest_v2.server_stubs.model.Vorgang;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Test;
import org.springframework.test.util.ReflectionTestUtils;

class VorgangMapperTest {
    private final VorgangMapper mapper = mapper();

    @Test
    void givenVorgangResponse_thenMapAllFields() {
        final VorgangResponse response = VorgangResponse.builder()
                .id("id")
                .akteId("akte")
                .titel("titel")
                .name("name")
                .betreff("subject")
                .originalMedium(VorgangMedium.PAPIER)
                .status(VorgangStatus.ABGESCHLOSSEN)
                .bearbeitungsstatus("processing")
                .zugriffsdefinition("access")
                .weitereEigenschaften(List.of(new Attribute("custom", "value")))
                .build();

        final Vorgang result = mapper.fromDomain(response);

        assertEquals("id", result.getId());
        assertEquals("akte", result.getAkteId());
        assertEquals("name", result.getName());
        assertEquals("titel", result.getTitel());
        assertEquals("subject", result.getBetreff());
        assertEquals(Vorgang.OriginalMediumEnum.PAPIER, result.getOriginalMedium());
        assertEquals(Vorgang.StatusEnum.ABGESCHLOSSEN, result.getStatus());
        assertEquals("processing", result.getBearbeitungsstatus());
        assertEquals("access", result.getZugriffsdefinition());
        assertEquals("custom", result.getWeitereEigenschaften().getFirst().getReference());
    }

    @Test
    void givenVorgangResponses_thenMapAllResponses() {
        final VorgangResponse response = VorgangResponse.builder()
                .id("id")
                .name("name")
                .titel("long name")
                .build();

        final List<Vorgang> result = mapper.fromDomain(List.of(response));

        assertEquals(List.of("id"), result.stream().map(Vorgang::getId).toList());
    }

    @Test
    void givenCreateVorgang_thenMapAllFields() {
        final CreateVorgang createVorgang = new CreateVorgang()
                .titel("titel")
                .betreff("subject")
                .hinweis("hinweis")
                .dfvId("dfv-id")
                .originalMedium(CreateVorgang.OriginalMediumEnum.PAPIER)
                .zugriffsdefinition("acl");

        final CreateVorgangRequest result = mapper.toDomain("akte-id", createVorgang);

        assertEquals("akte-id", result.akteId());
        assertEquals("titel", result.titel());
        assertEquals("subject", result.betreff());
        assertEquals("dfv-id", result.dfvId());
        assertEquals(VorgangMedium.PAPIER, result.originalMedium());
        assertEquals("hinweis", result.hinweis());
        assertEquals("acl", result.zugriffsdefinition());
    }

    @Test
    void givenPatchVorgang_thenMapAllFields() {
        final PatchVorgang patchVorgang = new PatchVorgang()
                .titel("updated title")
                .betreff("updated subject")
                .hinweis("updated note")
                .originalMedium(PatchVorgang.OriginalMediumEnum.HYBRID)
                .zugriffsdefinition("updated access")
                .weitereEigenschaften(Map.of("custom.attribute", "custom-value"));

        final UpdateVorgangRequest result = mapper.toDomain(patchVorgang);

        assertEquals("updated title", result.titel());
        assertEquals("updated subject", result.betreff());
        assertEquals("updated note", result.hinweis());
        assertEquals(VorgangMedium.HYBRID, result.originalMedium());
        assertEquals("updated access", result.zugriffsdefinition());
        assertEquals(Map.of("custom.attribute", "custom-value"), result.weitereEigenschaften());
    }

    private static VorgangMapper mapper() {
        final VorgangMapper mapper = new VorgangMapperImpl();
        ReflectionTestUtils.setField(mapper, "attributeMapper", new AttributeMapperImpl());
        return mapper;
    }
}
