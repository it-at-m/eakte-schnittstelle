package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.service;

import com.fabasoft.editions.schemas.gov.createsubfile.CreateSubFileRequestType;
import com.fabasoft.editions.schemas.gov.createsubfile.CreateSubFileResponseType;
import com.fabasoft.editions.schemas.gov.createsubfile.InchargeType;
import com.fabasoft.schemas.websvc.fscgovxml_1_1001_defaultwebservicedefinition.FSCGOVXML11001DefaultWebServiceDefinitionSoap;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.FabasoftTransaction;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.SubFileRequest;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.FabasoftRequestHandler;
import de.muenchen.oss.eakte.api.v2.gateway.domain.exception.EAkteException;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.RequestContext;
import java.util.List;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
@Slf4j
public class FabasoftSubFileService {
    private final FSCGOVXML11001DefaultWebServiceDefinitionSoap soapClient;
    private final FabasoftRequestHandler requestHandler;

    public String createSubFile(final RequestContext requestContext, final FabasoftTransaction transaction, final SubFileRequest request) {
        final CreateSubFileRequestType requestType = new CreateSubFileRequestType();
        requestType.setObjclass(request.type().getCoo());
        requestType.setReferrednumber(request.referredId());
        requestType.setObjmlname(request.titel());
        requestType.getFilesubj().addAll(List.of(request.betreff().split("\n")));
        requestType.setCreatedfromdefinition(request.dfvId());
        requestType.setIncharge(new InchargeType());
        log.debug("#createSubFile for {}", request);
        final CreateSubFileResponseType response = requestHandler.handleRequest("createSubFile", requestContext,
                () -> soapClient.soapCreateSubFile(requestType, transaction != null ? transaction.getHolder() : null));
        if (response != null && response.getSubfile() != null) {
            final String objectId = response.getSubfile().getObjaddress();
            log.info("#createSubFile created {} {}", request.type().getFabasoftReference(), objectId);
            return objectId;
        }
        throw new EAkteException("#createSubFile empty response");
    }
}
