package com.example.controller;

import com.example.models.Matiere;
import com.example.repository.MatiereRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/matieres")
public class MatiereController {

     @Autowired
    private MatiereRepository matiereRepository;

    @GetMapping
    public List<Matiere> getAllMatieres() {
        return matiereRepository.findAll();
    }   

    @GetMapping("/{id}")
    public ResponseEntity<Matiere> getMatiereById(@PathVariable Long id) {
        Optional<Matiere> matiere = matiereRepository.findById(id);
        return matiere.map(ResponseEntity::ok).orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping
    public Matiere createMatiere(@RequestBody Matiere matiere) {
        return matiereRepository.save(matiere);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Matiere> updateMatiere(@PathVariable Long id, @RequestBody Matiere matiereDetails) {
        Optional<Matiere> matiereOptional = matiereRepository.findById(id);
        if (matiereOptional.isPresent()) {
            Matiere matiere = matiereOptional.get();
            matiere.setNom(matiereDetails.getNom());
            Matiere updatedMatiere = matiereRepository.save(matiere);
            return ResponseEntity.ok(updatedMatiere);
        } else {
            return ResponseEntity.notFound().build();
        }
    }

}
