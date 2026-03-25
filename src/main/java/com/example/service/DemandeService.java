package com.example.service;

import com.example.models.Client;
import com.example.models.Demande;
import com.example.models.Statut;
import com.example.models.DemandeStatut;
import com.example.repository.ClientRepository;
import com.example.repository.DemandeRepository;
import com.example.repository.DemandeStatutRepository;
import com.example.repository.StatutRepository;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Optional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class DemandeService {

    @Autowired
    private DemandeRepository demandeRepository;

    @Autowired
    private ClientRepository clientRepository;

    @Autowired
    private StatutRepository statutRepository;

    @Autowired
    private DemandeStatutRepository demandeStatutRepository;
    
    @Transactional
    public Demande creerDemande(Demande demande) {
        validateDemande(demande);
        demande.setClients(resolveManagedClients(demande));

        //sprint3_tohiny
        Demande savedDemande = demandeRepository.save(demande);

        DemandeStatut historique = new DemandeStatut();

        historique.setDemande(savedDemande);
        historique.setDaty(new Date());
        historique.setTravaux("Initialisation de la demande");

        Statut statutCree = statutRepository.findById(1L)
        .orElseThrow(() -> new RuntimeException("Statut 'Créée' introuvable en base"));
        historique.setStatut(statutCree);

        demandeStatutRepository.save(historique);

        return savedDemande;
    }

    public List<Demande> getAllDemandes() {
        return demandeRepository.findAll();
    }

    public Optional<Demande> getDemandeById(Long id) {
        return demandeRepository.findById(id);
    }

    public Demande updateDemande(Long id, Demande modifiee) {
        Demande demande = demandeRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Demande introuvable pour l'id " + id));

        demande.setLieu(modifiee.getLieu());
        demande.setDistrict(modifiee.getDistrict());
        demande.setDaty(modifiee.getDaty());

        validateDemande(demande, modifiee.getClients());


        for (Client client : new ArrayList<>(demande.getClients())) {
            client.setDemande(null);
        }
        demande.getClients().clear();

        List<Client> managedClients = resolveManagedClients(demande, modifiee.getClients());
        demande.getClients().addAll(managedClients);

        return demandeRepository.save(demande);
    }

    public Demande updateDemande(Demande demande) {
        return demandeRepository.save(demande);
    }


    public Demande annulerDemande(Long id) {
         Demande demande = demandeRepository.findById(id)
            .orElseThrow(() -> new IllegalArgumentException("Demande introuvable avec l'id : " + id));


        DemandeStatut historique = new DemandeStatut();
        
        historique.setDemande(demande);
        historique.setDaty(new Date());
        historique.setTravaux("Annulation de la demande");

        Statut statutAnnule = statutRepository.findById(2L)
        .orElseThrow(() -> new RuntimeException("Statut 'Annulée' introuvable en base"));

        historique.setStatut(statutAnnule);

        demandeStatutRepository.save(historique);

        return demande;

        }

        public Demande terminerDemande(Long id) {
         Demande demande = demandeRepository.findById(id)
            .orElseThrow(() -> new IllegalArgumentException("Demande introuvable avec l'id : " + id));


        DemandeStatut historique = new DemandeStatut();
        
        historique.setDemande(demande);
        historique.setDaty(new Date());
        historique.setTravaux("terminer la demande");

        Statut statuttapitra = statutRepository.findById(3L)
        .orElseThrow(() -> new RuntimeException("Statut 'Annulée' introuvable en base"));

        historique.setStatut(statuttapitra);

        demandeStatutRepository.save(historique);

        return demande;

        }

    private void validateDemande(Demande demande) {
        validateDemande(demande, demande.getClients());
    }

    private void validateDemande(Demande demande, List<Client> incomingClients) {
        if (incomingClients == null) {
            incomingClients = new ArrayList<>();
        }

        if (demande.getLieu() == null || demande.getLieu().length() < 3) {
            throw new IllegalArgumentException("Le lieu doit comporter au moins 3 caracteres.");
        }
        if (demande.getDaty() == null || demande.getDaty().before(new Date())) {
            throw new IllegalArgumentException("La date de la demande doit etre une date future.");
        }
        // if (!demande.getDistrict().equalsIgnoreCase("SUD")
        //         && !demande.getDistrict().equalsIgnoreCase("NORD")) {
        //     throw new IllegalArgumentException("Le district doit etre soit 'SUD' soit 'NORD'.");
        // }
        if (incomingClients.isEmpty()) {
            throw new IllegalArgumentException("La demande doit etre associee a au moins un client.");
        }
        // if (demande.getDistrict().equalsIgnoreCase("NORD") && incomingClients.size() < 2) {
        //     throw new IllegalArgumentException(
        //             "Pour le district 'NORD', la demande doit etre associee a au moins 2 clients.");
        // }

        for (int i = 0; i < incomingClients.size(); i++) {
            Client incomingClient = incomingClients.get(i);
            if (incomingClient.getNom() == null || incomingClient.getNom().trim().length() < 2) {
                throw new IllegalArgumentException(
                        "Le nom du client a l'index " + i + " doit comporter au moins 2 caracteres.");
            }
        }
    }

    private List<Client> resolveManagedClients(Demande demande) {
        return resolveManagedClients(demande, demande.getClients());
    }

    private List<Client> resolveManagedClients(Demande demande, List<Client> incomingClients) {
        List<Client> managedClients = new ArrayList<>();

        for (Client incomingClient : incomingClients) {
            Client clientToAttach = incomingClient;
            if (incomingClient.getId() != null) {
                clientToAttach = clientRepository.findById(incomingClient.getId())
                        .orElseThrow(() -> new IllegalArgumentException(
                                "Client introuvable pour l'id " + incomingClient.getId()));
            }

            clientToAttach.setDemande(demande);
            managedClients.add(clientToAttach);
        }

        return managedClients;
    }

}
