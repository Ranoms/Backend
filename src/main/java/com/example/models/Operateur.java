package com.example.models;

import jakarta.persistence.*;

@Entity
@Table(name = "t_operateurs")
public class Operateur {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "operateur", nullable = false, length = 10)
    private String operateur;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getOperateur() {
        return operateur;
    }

    public void setOperateur(String operateur) {
        this.operateur = operateur;
    }

    public boolean comparer(double note, double seuil) {

        switch (operateur) {
            case ">":
                return note > seuil;

            case "<":
                return note < seuil;

            case "=":
                return note == seuil;

            case ">=":
                return note >= seuil;

            case "<=":
                return note <= seuil;

            default:
                return false;
        }
    }
}