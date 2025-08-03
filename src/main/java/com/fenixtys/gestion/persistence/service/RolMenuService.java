package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.RolMenuCrudRepository;
import com.fenixtys.gestion.persistence.entity.RolMenu;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class RolMenuService {

    private final RolMenuCrudRepository repository;

    public RolMenuService(RolMenuCrudRepository repository) {
        this.repository = repository;
    }

    public List<RolMenu> getAll() {
        return repository.findAll();
    }

    public Optional<RolMenu> getById(Long id) {
        return repository.findById(id);
    }

    public RolMenu save(RolMenu rolMenu) {
        return repository.save(rolMenu);
    }

    public RolMenu update(Long id, RolMenu rolMenu) {
        return repository.findById(id).map(existing -> {
            existing.setMenu(rolMenu.getMenu());
            existing.setRol(rolMenu.getRol());
            existing.setActivo(rolMenu.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("RolMenu no encontrado"));
    }

    public void delete(Long id) {
        repository.deleteById(id);
    }
}
