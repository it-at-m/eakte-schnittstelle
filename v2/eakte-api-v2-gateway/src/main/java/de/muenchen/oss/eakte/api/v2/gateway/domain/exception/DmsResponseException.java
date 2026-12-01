package de.muenchen.oss.eakte.api.v2.gateway.domain.exception;

import lombok.Getter;
import org.springframework.http.HttpStatus;

@Getter
@SuppressWarnings("PMD.MissingSerialVersionUID")
public class DmsResponseException extends DmsException {
    private final HttpStatus statusCode;
    private final String code;

    public DmsResponseException(final HttpStatus statusCode, final String code, final String message, final Throwable cause) {
        super(message, cause);
        this.statusCode = statusCode;
        this.code = code;
    }
}
