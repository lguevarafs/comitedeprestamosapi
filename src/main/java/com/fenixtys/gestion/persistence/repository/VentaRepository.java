package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.crud.VentaCrudRepository;
import com.fenixtys.gestion.persistence.entity.Venta;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Repository;

@Repository
public class VentaRepository {
    private VentaCrudRepository ventaCrudRepository;

    public List<Venta> findAll() {
        return (List<Venta>) ventaCrudRepository.findAll();
    }

    public Optional<List<Venta>> findDisponibles() {
        return ventaCrudRepository.findByVenActivo(true);
    }

    public Optional<Venta> findById(Long id) {
        return ventaCrudRepository.findById(id);
    }

    public Venta save(Venta venta) {
        return ventaCrudRepository.save(venta);
    }

}
