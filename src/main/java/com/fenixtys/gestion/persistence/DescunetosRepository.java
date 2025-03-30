package com.fenixtys.gestion.persistence;

import com.fenixtys.gestion.persistence.crud.DescunetosCrudRepository;
import com.fenixtys.gestion.persistence.entity.Descuentos;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Repository;

@Repository
public class DescunetosRepository {
    public DescunetosRepository() {
        super();
    }

    private DescunetosCrudRepository descunetosCrudRepository;

    public List<Descuentos> findAll() {
        return (List<Descuentos>) descunetosCrudRepository.findAll();
    }

    public Optional<List<Descuentos>> findDisponibles() {
        return descunetosCrudRepository.findByDscActivo(true);
    }

    public Optional<Descuentos> findById(Long id) {
        return descunetosCrudRepository.findById(id);
    }

    public Descuentos save(Descuentos descuentos) {
        return descunetosCrudRepository.save(descuentos);
    }

}
