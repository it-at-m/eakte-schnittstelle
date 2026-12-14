package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.soap;

import de.muenchen.oss.eakte.api.v2.gateway.domain.exception.EAkteException;
import de.muenchen.oss.eakte.api.v2.gateway.domain.exception.EAkteResponseException;
import de.muenchen.oss.eakte.api.v2.gateway.domain.exception.EAkteTimeoutException;
import de.muenchen.oss.eakte.api.v2.gateway.domain.model.RequestContext;
import jakarta.xml.ws.WebServiceException;
import java.net.http.HttpConnectTimeoutException;
import java.net.http.HttpTimeoutException;
import java.util.concurrent.Callable;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.apache.cxf.binding.soap.SoapFault;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.w3c.dom.NodeList;

/**
 * Helper class for handling making Fabasoft API calls and handling occurring errors.
 */
@Component
@RequiredArgsConstructor
@Slf4j
public class FabasoftRequestHandler {
    public static final String FS_NAMESPACE = "http://schemas.fabasoft.com/faultdetails";
    public static final String TAG_ERROR_REFERENCE = "ErrorReference";

    private final RequestContextProvider contextProvider;

    /**
     * Helper method for executing Fabasoft calls with given context and handle occurring errors by
     * extract response error codes and mapping to {@link EAkteException}s.
     *
     * @param name The name of the executing calls, used for clearer error messages.
     * @param requestContext The request context to execute the call under.
     * @param task The method to execute.
     * @return The return of the method.
     * @param <T> The return type of the method.
     */
    public <T> T handleRequest(final String name, final RequestContext requestContext, final Callable<T> task) {
        try {
            contextProvider.set(requestContext);
            return task.call();
        } catch (final WebServiceException e) {
            throw this.handleSoapFault(name, e);
        } catch (final Exception e) {
            // TODO different exceptions (e.g. Timeout, Client vs Server)
            throw fallbackEx(name, e);
        } finally {
            contextProvider.clear();
        }
    }

    /**
     * Method for extracting Fabasoft error codes from error responses.
     *
     * @param name The name of the call which lead to the exception, used of clearer error messages.
     * @param e The exception which contains the error response.
     * @return An exception containing the extracted error response information.
     */
    private EAkteException handleSoapFault(final String name, final WebServiceException e) {
        return switch (e.getCause()) {
        case SoapFault sf -> {
            final HttpStatus httpStatus = HttpStatus.resolve(sf.getStatusCode());
            if (sf.getDetail() == null) {
                yield new EAkteResponseException(httpStatus, null, sf.getMessage(), e);
            }
            final NodeList codeNodes = sf.getDetail().getElementsByTagNameNS(FS_NAMESPACE, TAG_ERROR_REFERENCE);
            final String code = codeNodes.getLength() == 1 ? codeNodes.item(0).getTextContent() : null;
            yield new EAkteResponseException(httpStatus, code, sf.getMessage(), e);
        }
        case HttpConnectTimeoutException ignored -> new EAkteTimeoutException(e);
        case HttpTimeoutException ignored -> new EAkteTimeoutException(e);
        case null, default -> fallbackEx(name, e);
        };
    }

    private EAkteException fallbackEx(final String name, final Exception e) {
        log.debug("Falling back to default for exception {}", e.getClass().getName());
        return new EAkteException("Error occurred during %s".formatted(name), e);
    }
}
