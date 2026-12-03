package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.webdav;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.time.Duration;
import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.validation.annotation.Validated;

@Data
@ConfigurationProperties("fabasoft.webdav")
@Validated
public class FabasoftWebdavProperties {
    @NotBlank private String url;
    @NotNull private Duration connectTimeout = Duration.ofSeconds(10);
    @NotNull private Duration readTimeout = Duration.ofSeconds(60);
}
