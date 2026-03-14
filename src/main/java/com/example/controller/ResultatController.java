package com.example.controller;

import com.example.models.Note;
import com.example.models.Param;
import com.example.models.Resolution;
import com.example.repository.NoteRepository;
import com.example.repository.ParamRepository;
import com.example.repository.ResolutionRepository;
import com.example.service.ResolutionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import java.util.Optional;

@RestController

@RequestMapping("/resultats")

public class ResultatController {        
    
    @Autowired
    private NoteRepository noteRepository;
    
    @Autowired
    private ParamRepository paramRepository;

    @Autowired
    private ResolutionRepository resolutionRepository;

    @Autowired
    private ResolutionService resolutionService;

    /**
     * @param candidatId
     * @param matiereId
     * @return
     */
    @PostMapping("/calculer/{candidatId}/{matiereId}")
        
        public double calculerResultat(
            @PathVariable Long candidatId,
            @PathVariable Long matiereId) {

            List<Note> notes = noteRepository.findByCandidatIdAndMatiereId(candidatId, matiereId);

            List<Param> params = paramRepository.findAllByMatiereId(matiereId);
            
                if (params.isEmpty()) {
                    throw new RuntimeException("Aucun paramètre trouvé pour la matière: " + matiereId);
                }
            
            double resultatFinal = 0;

        try {
            double resultat = resolutionService.calculer(notes, params); 
            return resultat;
        } catch (Exception e) {
            // En cas d'erreur, appliquer la logique par défaut
        }

        // Si aucun paramètre n'a donné de résultat, appliquer une logique par défaut
        // Pour JAVA: prendre le max, pour PHP: prendre la moyenne
        if (matiereId == 1) { // JAVA
            double max = Double.MIN_VALUE;
            for (Note note : notes) {
                if (note.getNote() > max) {
                    max = note.getNote();
                }
            }
            return max;
        } else if (matiereId == 2) { // PHP
            double somme = 0;
            for (Note note : notes) {
                somme += note.getNote();
            }
            return notes.size() > 0 ? somme / notes.size() : 0;
        }

          return resultatFinal;
    }
}
 
