package com.example.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.models.Client;
import com.example.repository.ClientRepository;
import java.util.Optional;

import java.util.List;

@Service
public class ClientService {

     @Autowired
    private ClientRepository clientRepository;

    public Client creerClient(Client client) {
        if(client.getNom() == null || client.getNom().length() < 3) {
            throw new IllegalArgumentException("Le Nom doit comporter au moins 3 caractères.");
        }

        if(client.getNom() == null  || client.getNom().isEmpty()) {
        throw new IllegalArgumentException("le nom doit etre remplire");
        }

        if(client.getContact().length() < 10) {
        throw new IllegalArgumentException("Le numero soit etre au moin 10 chiffre.");
    }
        return clientRepository.save(client);
    }

    public List<Client> getAllClients() {
    return clientRepository.findAll();
    }

    public Optional<Client> getClientById(Long id) {
        return clientRepository.findById(id);
    }

    public Client updateClient(Client client) {
        return clientRepository.save(client);
    }

    public boolean deleteClient(Long id) {
        if (clientRepository.existsById(id)) {
            clientRepository.deleteById(id);
            return true;
        }
        return false;
    }
}