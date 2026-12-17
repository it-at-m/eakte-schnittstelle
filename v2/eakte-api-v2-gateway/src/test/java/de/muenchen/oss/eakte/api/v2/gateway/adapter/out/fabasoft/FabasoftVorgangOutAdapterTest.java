package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

import com.fabasoft.schemas.websvc.fscgovxml_1_1001_defaultwebservicedefinition.FSCGOVXML11001DefaultWebServiceDefinitionSoap;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.FabasoftAttribute;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.FabasoftObjectType;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.FabasoftTransaction;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.GenericWriteObject;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.ResultObject;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.SubFileRequest;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.VorgangAttribute;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.mapper.FabasoftVorgangMapper;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.FabasoftRequestHandler;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.RequestContextProvider;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.service.FabasoftAttributeService;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.service.FabasoftSearchService;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.service.FabasoftSubFileService;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.service.FabasoftTransactionService;
import de.muenchen.oss.eakte.api.v2.gateway.domain.exception.BadInputException;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.RequestContext;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.SearchRequest;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.CreateVorgangRequest;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.UpdateVorgangRequest;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.VorgangMedium;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.vorgang.VorgangResponse;
import java.math.BigInteger;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.Captor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

@ExtendWith(MockitoExtension.class)
class FabasoftVorgangOutAdapterTest {
    private static final RequestContext CONTEXT = new RequestContext("user", null, null);
    private static final String VORGANG_ID = "COO.1.2.3";
    private static final SearchRequest REQUEST = SearchRequest.builder()
            .limit(25)
            .query("where")
            .attributes(Set.of("custom.attribute"))
            .build();

    private final FabasoftVorgangMapper vorgangMapper = FabasoftTestFixtures.vorgangMapper();

    @Mock
    private FabasoftSubFileService subFileService;

    @Mock
    private FabasoftAttributeService attributeService;

    @Mock
    private FabasoftSearchService searchService;

    @Mock
    private FSCGOVXML11001DefaultWebServiceDefinitionSoap soapClient;

    @Captor
    private ArgumentCaptor<SearchRequest> requestCaptor;

    @Captor
    private ArgumentCaptor<Set<String>> attributesCaptor;

    @Captor
    private ArgumentCaptor<FabasoftTransaction> transactionCaptor;

    @Test
    void givenSearchRequest_thenSearchWithDefaultAttributesAndMapResults() {
        final List<ResultObject> result = List.of(resultWithRequiredAttributes());
        when(searchService.searchObject(eq(CONTEXT), eq(FabasoftObjectType.VORGANG), requestCaptor.capture()))
                .thenReturn(result);

        final List<VorgangResponse> actual = adapter()
                .search(CONTEXT, REQUEST);

        assertEquals(List.of(vorgangMapper.toDomain(result.getFirst())), actual);
        final SearchRequest forwardedRequest = requestCaptor.getValue();
        assertEquals(REQUEST.limit(), forwardedRequest.limit());
        assertEquals(REQUEST.query(), forwardedRequest.query());
        assertTrue(forwardedRequest.attributes().containsAll(REQUEST.attributes()));
        assertTrue(forwardedRequest.attributes().containsAll(VorgangAttribute.getSearchReferences()));
    }

    @Test
    void givenSearchRequest_thenSearchBelowAkteAndMapResults() {
        final List<ResultObject> result = List.of(resultWithRequiredAttributes());
        when(searchService.searchObject(eq(CONTEXT), eq(FabasoftObjectType.VORGANG), requestCaptor.capture()))
                .thenReturn(result);

        final List<VorgangResponse> actual = adapter()
                .searchBellowAkte(CONTEXT, "COO.1.2.3", REQUEST);

        assertEquals(List.of(vorgangMapper.toDomain(result.getFirst())), actual);
        final SearchRequest forwardedRequest = requestCaptor.getValue();
        assertEquals(REQUEST.limit(), forwardedRequest.limit());
        assertEquals("(where) AND (.COOELAK@1.1001:referrednumber = 'COO.1.2.3')", forwardedRequest.query());
        assertTrue(forwardedRequest.attributes().containsAll(REQUEST.attributes()));
        assertTrue(forwardedRequest.attributes().containsAll(VorgangAttribute.getSearchReferences()));
    }

    @Test
    void givenSearchWithoutQuery_thenKeepAkteParentQueryOnly() {
        final SearchRequest request = SearchRequest.builder().limit(10).attributes(Set.of()).build();
        when(searchService.searchObject(eq(CONTEXT), eq(FabasoftObjectType.VORGANG), requestCaptor.capture()))
                .thenReturn(List.of());

        adapter()
                .searchBellowAkte(CONTEXT, "COO.1.2.3", request);

        assertEquals(".COOELAK@1.1001:referrednumber = 'COO.1.2.3'", requestCaptor.getValue().query());
    }

    @Test
    void givenExistingVorgang_thenGetAndMapResult() {
        final ResultObject result = resultWithRequiredAttributes();
        when(searchService.getObject(eq(CONTEXT), eq(FabasoftObjectType.VORGANG), eq("COO.1.2.3"), attributesCaptor.capture()))
                .thenReturn(Optional.of(result));

        final Optional<VorgangResponse> actual = adapter()
                .get(CONTEXT, "COO.1.2.3", Set.of("custom.attribute"));

        assertEquals(Optional.of(vorgangMapper.toDomain(result)), actual);
        assertTrue(attributesCaptor.getValue().containsAll(VorgangAttribute.getSearchReferences()));
    }

    @Test
    void givenUnknownVorgang_thenReturnEmpty() {
        when(searchService.getObject(eq(CONTEXT), eq(FabasoftObjectType.VORGANG), eq("COO.1.2.3"), attributesCaptor.capture()))
                .thenReturn(Optional.empty());

        final Optional<VorgangResponse> actual = adapter()
                .get(CONTEXT, "COO.1.2.3", Set.of());

        assertTrue(actual.isEmpty());
    }

    @Test
    void givenCreateVorgangRequest_thenCreateSubFileAndSetAttributes() {
        final CreateVorgangRequest request = CreateVorgangRequest.builder()
                .akteId("akte-id")
                .titel("name")
                .betreff("subject")
                .hinweis("note")
                .dfvId("dfv-id")
                .originalMedium(VorgangMedium.PAPIER)
                .zugriffsdefinition(FabasoftTestFixtures.ACCESS_DEFINITION_TEXT)
                .build();
        final SubFileRequest subFileRequest = new SubFileRequest(
                FabasoftObjectType.VORGANG, "akte-id", "name", "dfv-id", "subject");
        when(subFileService.createSubFile(eq(CONTEXT), any(FabasoftTransaction.class), eq(subFileRequest))).thenReturn(VORGANG_ID);

        final String actual = adapter().createAkteVorgang(CONTEXT, request);

        assertEquals(VORGANG_ID, actual);
        verify(subFileService).createSubFile(eq(CONTEXT), transactionCaptor.capture(), eq(subFileRequest));
        final ArgumentCaptor<GenericWriteObject> writeCaptor = ArgumentCaptor.forClass(GenericWriteObject.class);
        verify(attributeService).setAttributes(eq(CONTEXT), eq(transactionCaptor.getValue()), writeCaptor.capture());
        final GenericWriteObject writeObject = writeCaptor.getValue();
        assertEquals(VORGANG_ID, writeObject.getObjectCoo());
        assertEquals(1, writeObject.getObjectType().getENUM().size());
        assertEquals(VorgangAttribute.ORIGINAL_MEDIUM.getReference(), writeObject.getObjectType().getENUM().getFirst().getReference());
        assertEquals(BigInteger.valueOf(2), writeObject.getObjectType().getENUM().getFirst().getValue());
        assertEquals(1, writeObject.getObjectType().getOBJECT().size());
        assertEquals(VorgangAttribute.ZUGRIFFSDEFINITION.getReference(), writeObject.getObjectType().getOBJECT().getFirst().getReference());
        assertEquals(FabasoftTestFixtures.ACCESS_DEFINITION_ID, writeObject.getObjectType().getOBJECT().getFirst().getValue());
        assertEquals(1, writeObject.getObjectType().getSTRING().size());
        assertEquals(VorgangAttribute.HINWEIS.getReference(), writeObject.getObjectType().getSTRING().getFirst().getReference());
        assertEquals("note", writeObject.getObjectType().getSTRING().getFirst().getValue());
        verify(soapClient).soapCommit(transactionCaptor.getValue().getHolder());
    }

    @Test
    void givenUpdateVorgangRequest_thenSetAttributesAndReturnTrue() {
        final UpdateVorgangRequest request = UpdateVorgangRequest.builder()
                .hinweis("updated note")
                .build();
        final ArgumentCaptor<GenericWriteObject> writeCaptor = ArgumentCaptor.forClass(GenericWriteObject.class);

        final boolean actual = adapter().updateVorgang(CONTEXT, VORGANG_ID, request);

        assertTrue(actual);
        verify(attributeService).setAttributes(eq(CONTEXT), eq(null), writeCaptor.capture());
        assertEquals(VORGANG_ID, writeCaptor.getValue().getObjectCoo());
        assertEquals(VorgangAttribute.HINWEIS.getReference(), writeCaptor.getValue().getObjectType().getSTRING().getFirst().getReference());
        assertEquals("updated note", writeCaptor.getValue().getObjectType().getSTRING().getFirst().getValue());
    }

    @Test
    void givenEmptyUpdateRequest_thenThrowBadInputExceptionWithoutWritingAttributes() {
        assertThrows(BadInputException.class,
                () -> adapter().updateVorgang(CONTEXT, VORGANG_ID, UpdateVorgangRequest.builder().build()));

        verifyNoInteractions(attributeService);
    }

    @Test
    void givenVorgangId_thenBuildParentQuery() {
        assertEquals(".COOELAK@1.1001:referrednumber = 'COO.1.2.3'",
                FabasoftVorgangOutAdapter.getParentQuery("COO.1.2.3"));
    }

    private static ResultObject resultWithRequiredAttributes() {
        return new ResultObject("name", "COO.1.2.3", List.of(
                attribute(VorgangAttribute.TITEL_STRING, "titel"),
                attribute(VorgangAttribute.STATUS, BigInteger.TEN),
                attribute(VorgangAttribute.BEARBEITUNGSSTATUS_NAME, "processing"),
                attribute(VorgangAttribute.ORIGINAL_MEDIUM, BigInteger.ONE),
                attribute(VorgangAttribute.HINWEIS, "note")));
    }

    private static FabasoftAttribute attribute(final VorgangAttribute attribute, final Object value) {
        return FabasoftTestFixtures.searchAttribute(attribute, value);
    }

    private FabasoftVorgangOutAdapter adapter() {
        final FabasoftTransactionService transactionService = new FabasoftTransactionService(soapClient,
                new FabasoftRequestHandler(new RequestContextProvider()));
        return new FabasoftVorgangOutAdapter(searchService, subFileService, transactionService, attributeService, vorgangMapper);
    }

}
