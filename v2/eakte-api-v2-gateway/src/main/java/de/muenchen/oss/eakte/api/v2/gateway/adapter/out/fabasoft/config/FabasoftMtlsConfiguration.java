package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.config;

import java.io.IOException;
import java.io.InputStream;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.UnrecoverableKeyException;
import java.security.cert.CertificateException;
import javax.net.ssl.KeyManagerFactory;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class FabasoftMtlsConfiguration {
    @Bean
    public KeyManagerFactory fscKeyManagerFactory(final FabasoftProperties properties) {
        try {
            final KeyStore keyStore = KeyStore.getInstance("PKCS12");
            try (InputStream is = properties.getMtlsKeystoreLocation().getInputStream()) {
                keyStore.load(is, properties.getMtlsKeystorePassword().toCharArray());
            }
            final KeyManagerFactory kmf = KeyManagerFactory.getInstance(KeyManagerFactory.getDefaultAlgorithm());
            kmf.init(keyStore, properties.getMtlsKeystorePassword().toCharArray());
            return kmf;
        } catch (final KeyStoreException | IOException | NoSuchAlgorithmException | CertificateException | UnrecoverableKeyException e) {
            throw new RuntimeException("Error while loading mTLS client keystore", e);
        }
    }
}
