package com.example.controller;

import com.example.models.Correcteur;
import com.example.repository.CorrecteurRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/correcteurs")
public class CorrecteurController {
    @Autowired
    private CorrecteurRepository correcteurRepository;

    @GetMapping
    public List<Correcteur> getAllCorrecteurs() {
        return correcteurRepository.findAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Correcteur> getCorrecteurById(@PathVariable Long id) {
        Optional<Correcteur> correcteur = correcteurRepository.findById(id);
        return correcteur.map(ResponseEntity::ok).orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping
    public Correcteur createCorrecteur(@RequestBody Correcteur correcteur) {
        return correcteurRepository.save(correcteur);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Correcteur> updateCorrecteur(@PathVariable Long id, @RequestBody Correcteur correcteurDetails) {
        Optional<Correcteur> correcteurOptional = correcteurRepository.findById(id);
        if (correcteurOptional.isPresent()) {
            Correcteur correcteur = correcteurOptional.get();
            correcteur.setNom(correcteurDetails.getNom());
            Correcteur updatedCorrecteur = correcteurRepository.save(correcteur);
            return ResponseEntity.ok(updatedCorrecteur);
        } else {
            return ResponseEntity.notFound().build();
        }
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteCorrecteur(@PathVariable Long id) {
        if (correcteurRepository.existsById(id)) {
            correcteurRepository.deleteById(id);
            return ResponseEntity.noContent().build();
        } else {
            return ResponseEntity.notFound().build();
        }
    }
}
