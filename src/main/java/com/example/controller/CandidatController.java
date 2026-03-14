package com.example.controller;

import com.example.models.Candidat;
import com.example.repository.CandidatRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;


import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/candidats") 
public class CandidatController {

    @Autowired
    private CandidatRepository candidatRepository;

    @GetMapping
    public List<Candidat> getAllCandidats() {
        return candidatRepository.findAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Candidat> getCandidatById(@PathVariable Long id) {
        Optional<Candidat> candidat = candidatRepository.findById(id);
        return candidat.map(ResponseEntity::ok).orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping
    public Candidat createCandidat(@RequestBody Candidat candidat) {
        return candidatRepository.save(candidat);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Candidat> updateCandidat(@PathVariable Long id, @RequestBody Candidat candidatDetails) {
        Optional<Candidat> candidatOptional = candidatRepository.findById(id);
        if (candidatOptional.isPresent()) {
            Candidat candidat = candidatOptional.get();
            candidat.setNom(candidatDetails.getNom());
            Candidat updatedCandidat = candidatRepository.save(candidat);
            return ResponseEntity.ok(updatedCandidat);
        } else {
            return ResponseEntity.notFound().build();
        }
    }
        @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteCandidat(@PathVariable Long id) {
        if (candidatRepository.existsById(id)) {
            candidatRepository.deleteById(id);
            return ResponseEntity.noContent().build();
        } else {
            return ResponseEntity.notFound().build();
        }
    }

        
}
