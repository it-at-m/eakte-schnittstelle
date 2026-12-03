package de.muenchen.oss.eakte.api.v2.gateway.domain.exception;

import lombok.Getter;

@SuppressWarnings("PMD.MissingSerialVersionUID")
@Getter
public class EAkteAbortException extends EAkteException {
    private final Throwable abortCause;
    private final Throwable originalCause;

    public EAkteAbortException(final String eAkteTransaction, final Throwable abortCause, final Throwable originalCause) {
        super("Aborting transaction failed: %s".formatted(eAkteTransaction), abortCause);
        this.abortCause = abortCause;
        this.originalCause = originalCause;
    }
}
