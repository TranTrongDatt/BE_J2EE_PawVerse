package J2EE.PawVerse.service;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.util.LinkedMultiValueMap;
import org.springframework.util.MultiValueMap;
import org.springframework.web.client.RestTemplate;

@Service
@Slf4j
public class ReCaptchaService {

    private static final String VERIFY_URL = "https://www.google.com/recaptcha/api/siteverify";

    @Value("${recaptcha.secret-key}")
    private String secretKey;

    private final RestTemplate restTemplate = new RestTemplate();

    public void verifyToken(String token) {
        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_FORM_URLENCODED);

            MultiValueMap<String, String> params = new LinkedMultiValueMap<>();
            params.add("secret", secretKey);
            params.add("response", token);

            HttpEntity<MultiValueMap<String, String>> request = new HttpEntity<>(params, headers);
            ReCaptchaResponse response = restTemplate.postForObject(VERIFY_URL, request, ReCaptchaResponse.class);

            if (response == null || !response.isSuccess()) {
                log.warn("reCAPTCHA verification failed for token: {}...", token.substring(0, Math.min(10, token.length())));
                throw new RuntimeException("Xác thực reCAPTCHA thất bại. Vui lòng thử lại.");
            }

            log.debug("reCAPTCHA verification succeeded");
        } catch (RuntimeException e) {
            throw e;
        } catch (Exception e) {
            log.error("Error verifying reCAPTCHA token", e);
            throw new RuntimeException("Không thể xác thực reCAPTCHA. Vui lòng thử lại sau.");
        }
    }

    @Data
    private static class ReCaptchaResponse {
        private boolean success;

        @JsonProperty("challenge_ts")
        private String challengeTs;

        private String hostname;

        @JsonProperty("error-codes")
        private String[] errorCodes;
    }
}
