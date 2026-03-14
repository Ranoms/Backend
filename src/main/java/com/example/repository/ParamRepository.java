package com.example.repository;



import com.example.models.Param;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;



@Repository

public interface ParamRepository extends JpaRepository<Param, Long> {
    @Query("SELECT p FROM Param p WHERE p.matiere.id = ?1")
    List<Param> findAllByMatiereId(Long matiereId);
}

