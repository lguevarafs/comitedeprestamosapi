package com.fenixtys.gestion.service;

import com.fenixtys.gestion.persistence.entity.Descuentos;
import com.fenixtys.gestion.persistence.repository.DescunetosRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class DescuentosService {

    private final DescunetosRepository descunetosRepository;

    @Autowired
    public DescuentosService(DescunetosRepository descunetosRepository) {
        this.descunetosRepository = descunetosRepository;
    }

    public List<Descuentos> getAll() {
        return descunetosRepository.findAll();
    }

    public Optional<List<Descuentos>> getDisponibles() {
        return descunetosRepository.findDisponibles();
    }

    public Optional<Descuentos> getById(Long id) {
        return descunetosRepository.findById(id);
    }

    public Descuentos save(Descuentos descuento) {
        return descunetosRepository.save(descuento);
    }
}
