package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.crud.RolMenuCrudRepository;
import com.fenixtys.gestion.persistence.entity.RolMenu;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Repository;

@Repository
public class RolMenuRepository {
    private RolMenuCrudRepository rolMenuCrudRepository;

    public List<RolMenu> findAll() {
        return (List<RolMenu>) rolMenuCrudRepository.findAll();
    }

    public Optional<List<RolMenu>> findDisponibles() {
        return rolMenuCrudRepository.findByRmeActivo(true);
    }

    public Optional<RolMenu> findById(Long id) {
        return rolMenuCrudRepository.findById(id);
    }

    public RolMenu save(RolMenu rolMenu) {
        return rolMenuCrudRepository.save(rolMenu);
    }

}
