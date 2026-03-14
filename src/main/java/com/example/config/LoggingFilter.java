package com.example.config;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.stereotype.Component;

import java.io.IOException;

@Component
public class LoggingFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        String method = httpRequest.getMethod();
        String path = httpRequest.getRequestURI();
        String contentType = httpRequest.getContentType();
        
        System.out.println("=== REQUÊTE ENTRANTE ===");
        System.out.println("Méthode: " + method);
        System.out.println("Path: " + path);
        System.out.println("Content-Type: " + contentType);
        System.out.println("========================");
        
        chain.doFilter(request, response);
        
        System.out.println("=== RÉPONSE SORTANTE ===");
        System.out.println("Status: " + response.getClass().getSimpleName());
        System.out.println("=======================");
    }
}
