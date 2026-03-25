package com.example.controller;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.example.models.Client;
import com.example.models.Demande;
import com.example.service.DemandeService;
import jakarta.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.format.DateTimeParseException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;
import java.util.Date;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/demandes")
public class DemandeController {
    
    @Autowired
    private DemandeService demandeService;

    @Autowired
    private ObjectMapper objectMapper;


    @GetMapping
    public List<Demande> getAllDemandes() {
        return demandeService.getAllDemandes();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Demande> getDemandeById(@PathVariable Long id) {
        Optional<Demande> demande = demandeService.getDemandeById(id);
        return demande.map(ResponseEntity::ok).orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<Demande> createDemande(HttpServletRequest request) {
        Demande demande = extractDemande(request);
        Demande saveDemande = demandeService.creerDemande(demande);

        return ResponseEntity.ok(saveDemande);
    }

    @PutMapping(
        value = "/{id}",
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    public ResponseEntity<Demande> updateDemande(@PathVariable Long id, HttpServletRequest request) {
        Demande modifiDemande = extractDemande(request);
        return demandeService.getDemandeById(id)
                .map(demande -> ResponseEntity.ok(demandeService.updateDemande(id, modifiDemande)))
                .orElseGet(() -> ResponseEntity.notFound().build());
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Demande> annuler(@PathVariable Long id) {
        Demande demandeAnnulee = demandeService.annulerDemande(id);
        return ResponseEntity.ok(demandeAnnulee);
    }
    
    @PostMapping("/{id}/terminer")
    public ResponseEntity<Demande> terminer(@PathVariable Long id) {
        Demande demandeTerminee = demandeService.terminerDemande(id);
        return ResponseEntity.ok(demandeTerminee);
    }

    private Demande extractDemande(HttpServletRequest request) {
        String contentType = request.getContentType();
        String rawBody = readRequestBody(request);

        if (contentType != null && (
                contentType.contains(MediaType.APPLICATION_JSON_VALUE)
                        || contentType.contains(MediaType.TEXT_PLAIN_VALUE))) {
            return parseJsonBody(rawBody);
        }

        if (contentType != null && (
                contentType.contains(MediaType.APPLICATION_FORM_URLENCODED_VALUE)
                        || contentType.contains(MediaType.MULTIPART_FORM_DATA_VALUE))) {
            return parseFormRequest(request);
        }

        if (rawBody != null && rawBody.trim().startsWith("{")) {
            return parseJsonBody(rawBody);
        }

        if (request.getParameterMap() != null && !request.getParameterMap().isEmpty()) {
            return parseFormRequest(request);
        }

        throw new IllegalArgumentException(
                "Le corps de la requete doit contenir une demande valide en JSON ou en formulaire.");
    }

    private String readRequestBody(HttpServletRequest request) {
        try {
            return new String(request.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        } catch (IOException ex) {
            throw new IllegalArgumentException("Impossible de lire le corps de la requete.");
        }
    }

    private Demande parseJsonBody(String rawBody) {
        try {
            return objectMapper.readValue(rawBody, Demande.class);
        } catch (JsonProcessingException ex) {
            String detail = ex.getOriginalMessage();
            throw new IllegalArgumentException(
                    "Le corps de la requete doit contenir un JSON valide pour une demande. Detail: " + detail);
        }
    }

    private Demande parseFormRequest(HttpServletRequest request) {
        Demande demande = new Demande();
        demande.setLieu(request.getParameter("lieu"));
        demande.setDistrict(request.getParameter("district"));
        demande.setDaty(parseDateValue(request.getParameter("daty")));
        demande.setClients(extractClientsFromParameters(request.getParameterMap()));
        return demande;
    }

    private Date parseDateValue(String value) {
        if (value == null || value.isBlank()) {
            return null;
        }

        try {
            LocalDateTime localDateTime = LocalDateTime.parse(value);
            return Date.from(localDateTime.atZone(ZoneId.systemDefault()).toInstant());
        } catch (DateTimeParseException ex) {
            throw new IllegalArgumentException("Le champ 'daty' doit avoir le format yyyy-MM-dd'T'HH:mm.");
        }
    }

    private List<Client> extractClientsFromParameters(Map<String, String[]> parameters) {
        List<String> rawIds = new ArrayList<>();

        collectParameterValues(parameters, rawIds, "clientIds");
        collectParameterValues(parameters, rawIds, "clients");
        collectParameterValues(parameters, rawIds, "clients[]");

        return rawIds.stream()
                .map(String::trim)
                .filter(value -> !value.isBlank())
                .map(this::toClient)
                .collect(Collectors.toList());
    }

    private void collectParameterValues(Map<String, String[]> parameters, List<String> target, String key) {
        String[] values = parameters.get(key);
        if (values == null) {
            return;
        }

        Arrays.stream(values)
                .filter(value -> value != null && !value.isBlank())
                .flatMap(value -> Arrays.stream(value.split(",")))
                .forEach(target::add);
    }

    private Client toClient(String rawId) {
        try {
            Client client = new Client();
            client.setId(Long.valueOf(rawId));
            return client;
        } catch (NumberFormatException ex) {
            throw new IllegalArgumentException("Les identifiants de clients doivent etre numeriques.");
        }
    }

}
