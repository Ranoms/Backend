package com.example.controller;

import com.example.models.Note;
import com.example.models.Candidat;
import com.example.models.Matiere;
import com.example.models.Correcteur;
import com.example.repository.NoteRepository;
import com.example.repository.CandidatRepository;
import com.example.repository.MatiereRepository;
import com.example.repository.CorrecteurRepository;
import com.example.controller.dto.NoteRequest;   


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.ResponseEntity;
import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/notes")
public class NoteController {
    
    @Autowired
    private NoteRepository noteRepository;

    @Autowired
    private CandidatRepository candidatRepository;

    @Autowired
    private MatiereRepository matiereRepository;

    @Autowired
    private CorrecteurRepository correcteurRepository;

    @GetMapping
    public List<Note> getAllNotes() {
        return noteRepository.findAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Note> getNoteById(@PathVariable Long id) {
        Optional<Note> note = noteRepository.findById(id);
        return note.map(ResponseEntity::ok).orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Note> createNote(@RequestBody NoteRequest request) {
        System.out.println("Requête POST /notes reçue avec: " + request);
        
        Optional<Candidat> candidat = candidatRepository.findById(request.getCandidatId());
        Optional<Matiere> matiere = matiereRepository.findById(request.getMatiereId());
        Optional<Correcteur> correcteur = correcteurRepository.findById(request.getCorrecteurId());

        System.out.println("Candidat trouvé: " + candidat.isPresent());
        System.out.println("Matière trouvée: " + matiere.isPresent());
        System.out.println("Correcteur trouvé: " + correcteur.isPresent());

        if (!candidat.isPresent() || !matiere.isPresent() || !correcteur.isPresent()) {
            System.out.println("IDs non trouvés - Candidat: " + request.getCandidatId() + 
                              ", Matiere: " + request.getMatiereId() + 
                              ", Correcteur: " + request.getCorrecteurId());
            return ResponseEntity.badRequest().build();
        }

        Note note = new Note();
        note.setCandidat(candidat.get());
        note.setMatiere(matiere.get());
        note.setCorrecteur(correcteur.get());
        note.setNote(request.getNote());

        try {
            Note savedNote = noteRepository.save(note);
            System.out.println("Note sauvegardée: " + savedNote);
            return ResponseEntity.ok(savedNote);
        } catch (DataIntegrityViolationException e) {
            System.out.println("Violation de contrainte: " + e.getMessage());
            return ResponseEntity.status(409).body(null); // 409 Conflict
        }
    }

    @PutMapping("/{id}")
    public ResponseEntity<Note> updateNote(@PathVariable Long id, @RequestBody NoteRequest request) {
        Optional<Note> noteOptional = noteRepository.findById(id);
        if (!noteOptional.isPresent()) {
            return ResponseEntity.notFound().build();
        }

        Optional<Candidat> candidat = candidatRepository.findById(request.getCandidatId());
        Optional<Matiere> matiere = matiereRepository.findById(request.getMatiereId());
        Optional<Correcteur> correcteur = correcteurRepository.findById(request.getCorrecteurId());

        if (!candidat.isPresent() || !matiere.isPresent() || !correcteur.isPresent()) {
            return ResponseEntity.badRequest().build();
        }

        Note note = noteOptional.get();
        note.setCandidat(candidat.get());
        note.setMatiere(matiere.get());
        note.setCorrecteur(correcteur.get());
        note.setNote(request.getNote());

        Note updatedNote = noteRepository.save(note);
        return ResponseEntity.ok(updatedNote);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteNote(@PathVariable Long id) {
        if (noteRepository.existsById(id)) {
            noteRepository.deleteById(id);
            return ResponseEntity.noContent().build();
        } else {
            return ResponseEntity.notFound().build();
        }
    }
}
