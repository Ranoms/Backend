package com.example.repository;

import com.example.models.Note;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface NoteRepository extends JpaRepository<Note, Long> {
    
    @Query("SELECT n FROM Note n WHERE n.candidat.id = :candidatId AND n.matiere.id = :matiereId")
    List<Note> findByCandidatIdAndMatiereId(@Param("candidatId") Long candidatId, @Param("matiereId") Long matiereId);
}

