package com.example.models;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.util.Date;

import jakarta.persistence.*;

@Entity    
@Table(name = "t_demande")

public class Demande {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private long id;

    @Column(name = "lieu", nullable = false)
    private String lieu;

    @Column(name = "district", nullable = false)
    private String district;

    @Column(name = "daty", nullable = false)
    @JsonFormat(pattern = "yyyy-MM-dd'T'HH:mm")
    private Date daty;
   
    @OneToMany(mappedBy = "demande", cascade = CascadeType.ALL, orphanRemoval = true)
    private java.util.List<Client> clients = new java.util.ArrayList<>();

    @OneToMany(mappedBy = "demande", cascade = CascadeType.ALL, orphanRemoval = true)
    private java.util.List<DemandeStatut> demandeStatuses = new java.util.ArrayList<>();

    public long getId() {
        return id;
    }

    public void setId(long id) {
        this.id = id;
    }

    public String getLieu() {
        return lieu;
    }

    public void setLieu(String lieu) {
        this.lieu = lieu;
    }

    public String getDistrict() {
        return district;
    }

    public void setDistrict(String district) {
        this.district = district;
    }

    public Date getDaty() {
        return daty;
    }

    public void setDaty(Date daty) {
        this.daty = daty;
    }

    public java.util.List<Client> getClients() {
        return clients;
    }

    public void setClients(java.util.List<Client> clients) {
        this.clients = clients;
    }

    public java.util.List<DemandeStatut> getDemandeStatus() {
        return demandeStatuses;
    }
    
    public void setDemandeStatus(java.util.List<DemandeStatut> demandeStatus) {
        this.demandeStatuses = demandeStatus;
    }    
}
