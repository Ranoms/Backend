package com.example.models;

import java.util.Date;

import jakarta.persistence.*;

@Entity
@Table(name = "t_devis")
public class Devis {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "montant_total", nullable = false)
    private double montantTotal;

    @Column(name = "daty", nullable = false)
    private Date daty;

    @ManyToOne
    @JoinColumn(name = "type_devis_id")
    private TypeDevis typeDevis;

    @ManyToOne
    @JoinColumn(name = "demande_id")
    private Demande demande;


    @OneToMany(mappedBy = "devis", cascade = CascadeType.ALL, orphanRemoval = true)
    private java.util.List<DetailDevis> detailDevis = new java.util.ArrayList<>();

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public double getMontantTotal() {
        return montantTotal;
    }

    public void setMontantTotal(double montantTotal) {
        this.montantTotal = montantTotal;
    }

    public Date getDaty() {
        return daty;
    }

    public void setDaty(Date daty) {
        this.daty = daty;
    }

    public TypeDevis getTypeDevis() {
        return typeDevis;
    }

    public void setTypeDevis(TypeDevis typeDevis) {
        this.typeDevis = typeDevis;
    } 

    public Demande getDemande() {
        return demande;
    }

    public void setDemande(Demande demande) {
        this.demande = demande;
    }

       public java.util.List<DetailDevis> getDetailDevis() {
        return detailDevis;
    }

    public void setDetailDevis(java.util.List<DetailDevis> detailDevis) {
        this.detailDevis = detailDevis;
    }
}
