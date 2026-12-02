package de.muenchen.oss.eakte.api.v2.gateway.domain.exception;

import lombok.Getter;
import org.springframework.http.HttpStatus;

@Getter
@SuppressWarnings("PMD.MissingSerialVersionUID")
public class EAkteResponseException extends EAkteException {
    private final HttpStatus eakteHttpStatusCode;
    private final String eakteErrorReference;

    public EAkteResponseException(final HttpStatus eakteHttpStatusCode, final String eakteErrorReference, final String message, final Throwable cause) {
        super(message, cause);
        this.eakteHttpStatusCode = eakteHttpStatusCode;
        this.eakteErrorReference = eakteErrorReference;
    }
}
