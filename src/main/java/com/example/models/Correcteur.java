package com.example.models;

import jakarta.persistence.*;

@Entity    
@Table(name = "t_Correcteurs")
public class Correcteur {
        
        @Id
        @GeneratedValue(strategy = GenerationType.IDENTITY)
        private Long id;

        @Column(name = "nom", nullable = false)
        private String nom;

        @OneToMany(mappedBy = "correcteur", cascade = CascadeType.ALL, orphanRemoval = true)
        private java.util.List<Note> notes = new java.util.ArrayList<>();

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

        public java.util.List<Note> getNotes() {
            return notes;
        }
    }

