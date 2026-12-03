package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.webdav;

import java.net.http.HttpClient;
import java.security.KeyManagementException;
import java.security.NoSuchAlgorithmException;
import javax.net.ssl.KeyManagerFactory;
import javax.net.ssl.SSLContext;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.client.JdkClientHttpRequestFactory;
import org.springframework.web.client.RestClient;

@Configuration
public class FabasoftWebdavConfiguration {
    @Bean(destroyMethod = "close")
    public HttpClient fscWebdavHttpClient(final FabasoftWebdavProperties properties, final KeyManagerFactory fscKeyManagerFactory) {
        try {
            final SSLContext sslContext = SSLContext.getInstance("TLS");
            sslContext.init(fscKeyManagerFactory.getKeyManagers(), null, null);
            return HttpClient.newBuilder()
                    .sslContext(sslContext)
                    .connectTimeout(properties.getConnectTimeout())
                    .followRedirects(HttpClient.Redirect.NEVER)
                    .build();
        } catch (final NoSuchAlgorithmException | KeyManagementException e) {
            throw new IllegalStateException("Could not configure WebDAV mTLS", e);
        }
    }

    @Bean
    public RestClient fscWebdavRestClient(final FabasoftWebdavProperties properties,
            @Qualifier("fscWebdavHttpClient") final HttpClient httpClient) {
        final JdkClientHttpRequestFactory requestFactory = new JdkClientHttpRequestFactory(httpClient);
        requestFactory.setReadTimeout(properties.getReadTimeout());
        return RestClient.builder().requestFactory(requestFactory).build();
    }
}
