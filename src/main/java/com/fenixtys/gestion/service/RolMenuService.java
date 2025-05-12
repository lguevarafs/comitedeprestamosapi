package com.fenixtys.gestion.service;

import com.fenixtys.gestion.persistence.entity.RolMenu;
import com.fenixtys.gestion.persistence.repository.RolMenuRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class RolMenuService {

    private final RolMenuRepository rolMenuRepository;

    @Autowired
    public RolMenuService(RolMenuRepository rolMenuRepository) {
        this.rolMenuRepository = rolMenuRepository;
    }

    public List<RolMenu> getAll() {
        return rolMenuRepository.findAll();
    }

    public Optional<List<RolMenu>> getDisponibles() {
        return rolMenuRepository.findDisponibles();
    }

    public Optional<RolMenu> getById(Long id) {
        return rolMenuRepository.findById(id);
    }

    public RolMenu save(RolMenu rolMenu) {
        return rolMenuRepository.save(rolMenu);
    }
}
