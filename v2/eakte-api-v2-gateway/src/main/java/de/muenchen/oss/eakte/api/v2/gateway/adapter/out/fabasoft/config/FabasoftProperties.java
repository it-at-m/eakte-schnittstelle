package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.config;

import jakarta.validation.constraints.NotNull;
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
}
