package com.example.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import java.util.Date;

import jakarta.persistence.GenerationType;
import jakarta.persistence.GeneratedValue;

@Entity 
@Table(name = "t_demande_statut")
public class DemandeStatut {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY) 
    private Long id;

    @Column(name="travaux" ,nullable = false)
    private String travaux;

    @Column(name = "daty", nullable =false)
    private Date daty;

    @ManyToOne
    @JoinColumn(name = "demande_id")
    @JsonIgnore
    private Demande demande;


    @ManyToOne
    @JoinColumn(name = "statut_id")
    private Statut statut;


    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTravaux() {
        return travaux;
    }

    public void setTravaux(String travaux) {
        this.travaux = travaux;
    }

    public Date getDaty() {
        return daty;
    }

    public void setDaty(Date daty) {
        this.daty = daty;
    }
    
    public Demande getDemande() {
        return demande; 
    }
        
    public void setDemande(Demande demande) {
        this.demande = demande;
    }

    public Statut getStatut() {
        return statut; 
    }
        
    public void setStatut(Statut statut) {
        this.statut = statut;
    }
}
