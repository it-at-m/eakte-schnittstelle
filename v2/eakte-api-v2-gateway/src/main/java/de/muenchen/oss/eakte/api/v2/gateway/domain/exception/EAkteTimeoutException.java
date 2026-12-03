package de.muenchen.oss.eakte.api.v2.gateway.domain.exception;

@SuppressWarnings("PMD.MissingSerialVersionUID")
public class EAkteTimeoutException extends EAkteException {
    public EAkteTimeoutException(final Throwable cause) {
        super("The request to the eAkte service timed out", cause);
    }
}
