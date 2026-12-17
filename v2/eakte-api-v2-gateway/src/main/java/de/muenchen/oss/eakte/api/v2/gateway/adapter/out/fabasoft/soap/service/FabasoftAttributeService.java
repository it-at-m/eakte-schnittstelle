package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.service;

import com.fabasoft.schemas.universal.ObjectType;
import com.fabasoft.schemas.universal.SetResponseType;
import com.fabasoft.schemas.websvc.fscgovxml_1_1001_defaultwebservicedefinition.FSCGOVXML11001DefaultWebServiceDefinitionSoap;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.FabasoftTransaction;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain.GenericWriteObject;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.FabasoftRequestHandler;
import de.muenchen.oss.eakte.api.v2.gateway.domain.exception.EAkteException;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.RequestContext;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
@Slf4j
public class FabasoftAttributeService {
    private final FSCGOVXML11001DefaultWebServiceDefinitionSoap soapClient;
    private final FabasoftRequestHandler requestHandler;

    public void setAttributes(final RequestContext requestContext, final FabasoftTransaction transaction, final GenericWriteObject writeObject) {
        if (writeObject.isEmpty()) {
            return;
        }
        final ObjectType request = writeObject.getObjectType();
        final SetResponseType response = requestHandler.handleRequest("setAttributes", requestContext,
                () -> soapClient.soapGenericSetProperties(request, transaction != null ? transaction.getHolder() : null));
        // Check for failed
        if (response.getFailed() != null && !response.getFailed().getAttr().isEmpty()) {
            throw new EAkteException("#setAttributes failed. Failed attributes: %s".formatted(response.getFailed().getAttr()));
        }
        log.info("#setAttributes on {}", writeObject.getObjectCoo());
    }
}
