package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.service;

import com.fabasoft.editions.schemas.gov.getuserinformation.GetUserInformationRequestType;
import com.fabasoft.editions.schemas.gov.getuserinformation.GetUserInformationResponseType;
import com.fabasoft.editions.schemas.gov.getuserinformation.UserRequestType;
import com.fabasoft.schemas.websvc.fscgovxml_1_1001_defaultwebservicedefinition.FSCGOVXML11001DefaultWebServiceDefinitionSoap;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.mapper.FabasoftBenutzerMapper;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap.FabasoftRequestHandler;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.Benutzer;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.RequestContext;
import java.util.Optional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class FabasoftUserService {
    private final FSCGOVXML11001DefaultWebServiceDefinitionSoap soapClient;
    private final FabasoftRequestHandler requestHandler;
    private final FabasoftBenutzerMapper benutzerMapper;

    public Optional<Benutzer> getByUsername(final RequestContext context, final String username) {
        final GetUserInformationRequestType request = new GetUserInformationRequestType();
        final UserRequestType user = new UserRequestType();
        user.setLogin(username);
        request.setUser(user);
        final GetUserInformationResponseType response = requestHandler.handleRequest("searchObject", context,
                () -> soapClient.soapGetUserInformation(request, null));
        // TODO handle not found
        return Optional.ofNullable(benutzerMapper.toDomain(response));
    }
}
