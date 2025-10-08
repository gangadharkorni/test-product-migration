package com.example.productmigrationservice.controller;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.core.oidc.user.OidcUser;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Map;

@RestController
public class AuthController {

    @Value("${frontend.url}")
    private String frontendUrl;

    // This endpoint is the defaultSuccessUrl from SecurityConfig
    @GetMapping("/login/success")
    public void loginSuccess(@AuthenticationPrincipal OidcUser principal, HttpServletResponse response) throws IOException {
        // The ID token is what contains the user's identity information
        String idToken = principal.getIdToken().getTokenValue();

        // Redirect to the frontend URL with the token in the query parameter
        String redirectUrl = frontendUrl + "/?token=" + idToken;
        response.sendRedirect(redirectUrl);
    }

    // A sample protected endpoint to test authentication
    @GetMapping("/api/v1/user")
    public Map<String, Object> getUser(@AuthenticationPrincipal Jwt principal) {
        return principal.getClaims();
    }
}
