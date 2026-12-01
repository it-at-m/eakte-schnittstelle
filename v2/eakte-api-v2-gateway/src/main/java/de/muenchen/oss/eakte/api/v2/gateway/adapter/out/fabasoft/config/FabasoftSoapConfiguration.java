package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.config;

import com.fabasoft.schemas.websvc.fscgovxml_1_1001_defaultwebservicedefinition.FSCGOVXML11001DefaultWebServiceDefinition;
import com.fabasoft.schemas.websvc.fscgovxml_1_1001_defaultwebservicedefinition.FSCGOVXML11001DefaultWebServiceDefinitionSoap;
import de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.RequestContextInjectInterceptor;
import jakarta.xml.ws.BindingProvider;
import jakarta.xml.ws.soap.SOAPBinding;
import java.util.Map;
import javax.net.ssl.KeyManagerFactory;
import org.apache.cxf.configuration.jsse.TLSClientParameters;
import org.apache.cxf.endpoint.Client;
import org.apache.cxf.frontend.ClientProxy;
import org.apache.cxf.transport.http.HTTPConduit;
import org.apache.cxf.transports.http.configuration.HTTPClientPolicy;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class FabasoftSoapConfiguration {

    @Bean
    public FSCGOVXML11001DefaultWebServiceDefinition getSoapService() {
        return new FSCGOVXML11001DefaultWebServiceDefinition();
    }

    @Bean
    public FSCGOVXML11001DefaultWebServiceDefinitionSoap getSoapClient(final FSCGOVXML11001DefaultWebServiceDefinition service,
            final FabasoftSoapProperties fabasoftProperties,
            final RequestContextInjectInterceptor contextInterceptor,
            final KeyManagerFactory fscKeyManagerFactory) {
        final FSCGOVXML11001DefaultWebServiceDefinitionSoap soapClient = service.getFSCGOVXML11001DefaultWebServiceDefinitionSoap();

        final BindingProvider bp = (BindingProvider) soapClient;
        final Map<String, Object> ctx = bp.getRequestContext();
        ctx.put(BindingProvider.ENDPOINT_ADDRESS_PROPERTY, fabasoftProperties.getUrl());
        ctx.put(HTTPConduit.NO_IO_EXCEPTIONS, true);
        ctx.put(HTTPConduit.PROCESS_FAULT_ON_HTTP_400, true);
        @SuppressWarnings("PMD.CloseResource")
        final Client client = ClientProxy.getClient(soapClient);
        final HTTPConduit conduit = (HTTPConduit) client.getConduit();
        // enable MTOM
        final SOAPBinding binding = (SOAPBinding) ((BindingProvider) soapClient).getBinding();
        binding.setMTOMEnabled(true);
        // configure timeouts
        final HTTPClientPolicy policy = new HTTPClientPolicy();
        policy.setConnectionTimeout(fabasoftProperties.getConnectTimeout().toMillis());
        policy.setReceiveTimeout(fabasoftProperties.getReadTimeout().toMillis());
        conduit.setClient(policy);
        // configure mtls
        final TLSClientParameters tlsParams = new TLSClientParameters();
        tlsParams.setKeyManagers(fscKeyManagerFactory.getKeyManagers());
        conduit.setTlsClientParameters(tlsParams);
        // add context interceptor
        client.getOutInterceptors().add(contextInterceptor);

        return soapClient;
    }
}
