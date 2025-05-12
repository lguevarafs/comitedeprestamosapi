package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.crud.ProductoCrudRepository;
import com.fenixtys.gestion.persistence.entity.Producto;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Repository;

@Repository
public class ProductoRepository {
    private ProductoCrudRepository productoCrudRepository;

    public List<Producto> findAll() {
        return (List<Producto>) productoCrudRepository.findAll();
    }

    public Optional<List<Producto>> findDisponibles() {
        return productoCrudRepository.findByProActivo(true);
    }

    public Optional<Producto> findById(Long id) {
        return productoCrudRepository.findById(id);
    }

    public Producto save(Producto producto) {
        return productoCrudRepository.save(producto);
    }

}
