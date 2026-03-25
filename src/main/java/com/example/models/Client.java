package com.example.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;

@Entity    
@Table(name = "t_client")
public class Client {
        
        @Id
        @GeneratedValue(strategy = GenerationType.IDENTITY)
        private Long id;

        @Column(name = "nom", nullable = false)
        
        private String nom;

        @Column(name = "contact", nullable = false)
        private String contact;

        @ManyToOne
        @JoinColumn(name = "demande_id")
        @JsonIgnore
        private Demande demande;

        public Long getId() {
            return id;
        }

        public void setId(Long id) {
            this.id = id;
        }

        public String getNom() {
            return nom;
        }

        public void setNom(String nom) {
            this.nom = nom;
        }

        public String getContact() {
            return contact;
        }

        public void setContact(String contact) {
            this.contact = contact;
        }

        public Demande getDemande() {
            return demande;
        }
        public void setDemande(Demande demande) {
            this.demande = demande;
        }
    }

