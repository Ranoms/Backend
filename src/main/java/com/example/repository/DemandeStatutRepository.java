package com.example.repository;

import com.example.models.DemandeStatut;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DemandeStatutRepository extends JpaRepository<DemandeStatut, Long> {
    DemandeStatut findFirstByDemandeIdOrderByDatyDesc(Long demandeId);
}

    