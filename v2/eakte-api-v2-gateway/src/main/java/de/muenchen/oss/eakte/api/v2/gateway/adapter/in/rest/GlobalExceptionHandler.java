package de.muenchen.oss.eakte.api.v2.gateway.adapter.in.rest;

import de.muenchen.oss.eakte.api.v2.gateway.domain.exception.BadInputException;
import de.muenchen.oss.eakte.api.v2.gateway.domain.exception.EAkteResponseException;
import de.muenchen.oss.eakte.api.v2.gateway.domain.exception.EAkteTimeoutException;
import jakarta.validation.ConstraintViolation;
import jakarta.validation.ConstraintViolationException;

import java.util.stream.Collectors;
import org.springframework.http.HttpStatus;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.ProblemDetail;
import org.springframework.web.ErrorResponse;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.mvc.method.annotation.ResponseEntityExceptionHandler;

@ControllerAdvice
public class GlobalExceptionHandler extends ResponseEntityExceptionHandler {
    @ExceptionHandler(
        {
                EAkteResponseException.class
        }
    )
    public ErrorResponse handleEAkteException(final EAkteResponseException ex) {
        final HttpStatusCode statusCode = switch (ex.getEakteErrorReference()) {
        case "COOSYSTEM@1.1:COOERR_INVOBJADDR" -> HttpStatus.BAD_REQUEST;
        case "COOSYSTEM@1.1:COOERR_NOLOGIN" -> HttpStatus.UNAUTHORIZED;
        case null, default -> HttpStatus.INTERNAL_SERVER_ERROR;
        };
        final ProblemDetail problemDetail = ProblemDetail.forStatus(statusCode);
        problemDetail.setDetail(ex.getMessage());
        problemDetail.setProperty("eAkteHttpStatusCode", ex.getEakteHttpStatusCode().value());
        problemDetail.setProperty("eAkteErrorReference", ex.getEakteErrorReference());
        return ErrorResponse.builder(ex, problemDetail).build();
    }

    @ExceptionHandler({ EAkteTimeoutException.class })
    public ErrorResponse handleEAkteTimeoutException(final EAkteTimeoutException ex) {
        return ErrorResponse.builder(ex, ProblemDetail.forStatusAndDetail(HttpStatus.GATEWAY_TIMEOUT, ex.getMessage())).build();
    }

    @ExceptionHandler({ BadInputException.class })
    public ErrorResponse handleBadInputException(final BadInputException ex) {
        return ErrorResponse.builder(ex, ProblemDetail.forStatusAndDetail(HttpStatus.BAD_REQUEST, ex.getMessage())).build();
    }

    @ExceptionHandler({ ConstraintViolationException.class })
    public ErrorResponse handleValidationException(final ConstraintViolationException ex) {
        final ProblemDetail problemDetail = ProblemDetail.forStatus(HttpStatus.BAD_REQUEST);
        problemDetail.setDetail("The request failed validation. See validationErrors for further information.");
        problemDetail.setProperty("validationErrors", ex.getConstraintViolations().stream().collect(Collectors.groupingBy(
                i -> i.getPropertyPath().toString(),
                Collectors.mapping(ConstraintViolation::getMessage, Collectors.toList()))));
        return ErrorResponse.builder(ex, problemDetail).build();
    }
}
