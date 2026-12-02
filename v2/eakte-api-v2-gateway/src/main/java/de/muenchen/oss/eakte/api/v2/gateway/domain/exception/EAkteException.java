package de.muenchen.oss.eakte.api.v2.gateway.domain.exception;

@SuppressWarnings("PMD.MissingSerialVersionUID")
public class EAkteException extends RuntimeException {
    public EAkteException(final String message, final Throwable cause) {
        super(message, cause);
    }

    public EAkteException(final String message) {
        super(message);
    }
}
