package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.config;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.util.List;
import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.core.io.Resource;
import org.springframework.validation.annotation.Validated;

@Data
@ConfigurationProperties("fabasoft")
@Validated
public class FabasoftProperties {
    @NotNull private Resource mtlsKeystoreLocation;
    private String mtlsKeystorePassword;
    /**
     * Mapping of Zugriffsdefinitionen.
     */
    @NotNull private List<@NotNull @Valid MappingEntry> zugriffsdefinitionen = List.of();

    public record MappingEntry(
            @NotBlank String text,
            @NotBlank String id
    // TODO readonly?
    ) {
    }
}
